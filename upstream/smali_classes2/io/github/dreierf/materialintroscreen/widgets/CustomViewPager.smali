.class public Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;
.super Landroid/view/ViewGroup;
.source "CustomViewPager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ViewPositionComparator;,
        Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$LayoutParams;,
        Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$PagerObserver;,
        Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$MyAccessibilityDelegate;,
        Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$SavedState;,
        Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$DecorView;,
        Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$OnAdapterChangeListener;,
        Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$PageTransformer;,
        Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$SimpleOnPageChangeListener;,
        Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$OnPageChangeListener;,
        Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;
    }
.end annotation


# static fields
.field private static final CLOSE_ENOUGH:I = 0x2

.field private static final COMPARATOR:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;",
            ">;"
        }
    .end annotation
.end field

.field private static final DEBUG:Z = false

.field private static final DEFAULT_GUTTER_SIZE:I = 0x10

.field private static final DEFAULT_OFFSCREEN_PAGES:I = 0x1

.field private static final DRAW_ORDER_DEFAULT:I = 0x0

.field private static final DRAW_ORDER_FORWARD:I = 0x1

.field private static final DRAW_ORDER_REVERSE:I = 0x2

.field private static final INVALID_POINTER:I = -0x1

.field private static final LAYOUT_ATTRS:[I

.field private static final MAX_SETTLE_DURATION:I = 0x258

.field private static final MIN_DISTANCE_FOR_FLING:I = 0x19

.field private static final MIN_FLING_VELOCITY:I = 0x190

.field public static final SCROLL_STATE_DRAGGING:I = 0x1

.field public static final SCROLL_STATE_IDLE:I = 0x0

.field public static final SCROLL_STATE_SETTLING:I = 0x2

.field private static final TAG:Ljava/lang/String; = "CustomViewPager"

.field private static final USE_CACHE:Z = false

.field private static final sInterpolator:Landroid/view/animation/Interpolator;

.field private static final sPositionComparator:Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ViewPositionComparator;


# instance fields
.field private mActivePointerId:I

.field private mAdapter:Landroidx/viewpager/widget/PagerAdapter;

.field private mAdapterChangeListeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$OnAdapterChangeListener;",
            ">;"
        }
    .end annotation
.end field

.field private mBottomPageBounds:I

.field private mCalledSuper:Z

.field private mChildHeightMeasureSpec:I

.field private mChildWidthMeasureSpec:I

.field private mCloseEnough:I

.field private mCurItem:I

.field private mDecorChildCount:I

.field private mDefaultGutterSize:I

.field private mDrawingOrder:I

.field private mDrawingOrderedChildren:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private final mEndScrollRunnable:Ljava/lang/Runnable;

.field private mExpectedAdapterCount:I

.field private mFakeDragBeginTime:J

.field private mFakeDragging:Z

.field private mFirstLayout:Z

.field private mFirstOffset:F

.field private mFlingDistance:I

.field private mGutterSize:I

.field private mInLayout:Z

.field private mInitialMotionX:F

.field private mInitialMotionY:F

.field private mInternalPageChangeListener:Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$OnPageChangeListener;

.field private mIsBeingDragged:Z

.field private mIsScrollStarted:Z

.field private mIsUnableToDrag:Z

.field private final mItems:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;",
            ">;"
        }
    .end annotation
.end field

.field private mLastMotionX:F

.field private mLastMotionY:F

.field private mLastOffset:F

.field private mLeftEdge:Landroidx/core/widget/EdgeEffectCompat;

.field private mMarginDrawable:Landroid/graphics/drawable/Drawable;

.field private mMaximumVelocity:I

.field private mMinimumVelocity:I

.field private mNeedCalculatePageOffsets:Z

.field private mObserver:Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$PagerObserver;

.field private mOffscreenPageLimit:I

.field private mOnPageChangeListener:Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$OnPageChangeListener;

.field private mOnPageChangeListeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$OnPageChangeListener;",
            ">;"
        }
    .end annotation
.end field

.field private mPageMargin:I

.field private mPageTransformer:Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$PageTransformer;

.field private mPopulatePending:Z

.field private mRestoredAdapterState:Landroid/os/Parcelable;

.field private mRestoredClassLoader:Ljava/lang/ClassLoader;

.field private mRestoredCurItem:I

.field private mRightEdge:Landroidx/core/widget/EdgeEffectCompat;

.field private mScrollState:I

.field private mScroller:Landroid/widget/Scroller;

.field private mScrollingCacheEnabled:Z

.field private mSetChildrenDrawingOrderEnabled:Ljava/lang/reflect/Method;

.field private final mTempItem:Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;

.field private final mTempRect:Landroid/graphics/Rect;

.field private mTopPageBounds:I

.field private mTouchSlop:I

.field private mVelocityTracker:Landroid/view/VelocityTracker;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const v0, 0x10100b3

    .line 135
    filled-new-array {v0}, [I

    move-result-object v0

    sput-object v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->LAYOUT_ATTRS:[I

    .line 153
    new-instance v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$1;

    invoke-direct {v0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$1;-><init>()V

    sput-object v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->COMPARATOR:Ljava/util/Comparator;

    .line 160
    new-instance v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$2;

    invoke-direct {v0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$2;-><init>()V

    sput-object v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->sInterpolator:Landroid/view/animation/Interpolator;

    .line 264
    new-instance v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ViewPositionComparator;

    invoke-direct {v0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ViewPositionComparator;-><init>()V

    sput-object v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->sPositionComparator:Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ViewPositionComparator;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 404
    invoke-direct {p0, p1}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;)V

    .line 168
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mItems:Ljava/util/ArrayList;

    .line 169
    new-instance p1, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;

    invoke-direct {p1}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;-><init>()V

    iput-object p1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mTempItem:Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;

    .line 171
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mTempRect:Landroid/graphics/Rect;

    const/4 p1, -0x1

    .line 175
    iput p1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mRestoredCurItem:I

    const/4 v0, 0x0

    .line 176
    iput-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mRestoredAdapterState:Landroid/os/Parcelable;

    .line 177
    iput-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mRestoredClassLoader:Ljava/lang/ClassLoader;

    const v0, -0x800001

    .line 192
    iput v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mFirstOffset:F

    const v0, 0x7f7fffff    # Float.MAX_VALUE

    .line 193
    iput v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mLastOffset:F

    const/4 v0, 0x1

    .line 202
    iput v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mOffscreenPageLimit:I

    .line 220
    iput p1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mActivePointerId:I

    .line 247
    iput-boolean v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mFirstLayout:Z

    const/4 p1, 0x0

    .line 248
    iput-boolean p1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mNeedCalculatePageOffsets:Z

    .line 282
    new-instance v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$3;

    invoke-direct {v0, p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$3;-><init>(Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;)V

    iput-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mEndScrollRunnable:Ljava/lang/Runnable;

    .line 290
    iput p1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mScrollState:I

    .line 405
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->initViewPager()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 409
    invoke-direct {p0, p1, p2}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 168
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mItems:Ljava/util/ArrayList;

    .line 169
    new-instance p1, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;

    invoke-direct {p1}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;-><init>()V

    iput-object p1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mTempItem:Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;

    .line 171
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mTempRect:Landroid/graphics/Rect;

    const/4 p1, -0x1

    .line 175
    iput p1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mRestoredCurItem:I

    const/4 p2, 0x0

    .line 176
    iput-object p2, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mRestoredAdapterState:Landroid/os/Parcelable;

    .line 177
    iput-object p2, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mRestoredClassLoader:Ljava/lang/ClassLoader;

    const p2, -0x800001

    .line 192
    iput p2, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mFirstOffset:F

    const p2, 0x7f7fffff    # Float.MAX_VALUE

    .line 193
    iput p2, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mLastOffset:F

    const/4 p2, 0x1

    .line 202
    iput p2, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mOffscreenPageLimit:I

    .line 220
    iput p1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mActivePointerId:I

    .line 247
    iput-boolean p2, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mFirstLayout:Z

    const/4 p1, 0x0

    .line 248
    iput-boolean p1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mNeedCalculatePageOffsets:Z

    .line 282
    new-instance p2, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$3;

    invoke-direct {p2, p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$3;-><init>(Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;)V

    iput-object p2, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mEndScrollRunnable:Ljava/lang/Runnable;

    .line 290
    iput p1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mScrollState:I

    .line 410
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->initViewPager()V

    return-void
.end method

.method static synthetic access$000(Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;I)V
    .locals 0

    .line 121
    invoke-direct {p0, p1}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->setScrollState(I)V

    return-void
.end method

.method static synthetic access$200(Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;)Landroidx/viewpager/widget/PagerAdapter;
    .locals 0

    .line 121
    iget-object p0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mAdapter:Landroidx/viewpager/widget/PagerAdapter;

    return-object p0
.end method

.method static synthetic access$300(Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;)I
    .locals 0

    .line 121
    iget p0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mCurItem:I

    return p0
.end method

.method static synthetic access$400()[I
    .locals 1

    .line 121
    sget-object v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->LAYOUT_ATTRS:[I

    return-object v0
.end method

.method private calculatePageOffsets(Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;ILio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;)V
    .locals 10

    .line 1301
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mAdapter:Landroidx/viewpager/widget/PagerAdapter;

    invoke-virtual {v0}, Landroidx/viewpager/widget/PagerAdapter;->getCount()I

    move-result v0

    .line 1302
    invoke-direct {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getClientWidth()I

    move-result v1

    if-lez v1, :cond_0

    .line 1303
    iget v2, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mPageMargin:I

    int-to-float v2, v2

    int-to-float v1, v1

    div-float/2addr v2, v1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    const/4 v1, 0x0

    if-eqz p3, :cond_6

    .line 1306
    iget v3, p3, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->position:I

    .line 1308
    iget v4, p1, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->position:I

    if-ge v3, v4, :cond_3

    .line 1311
    iget v4, p3, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->offset:F

    iget p3, p3, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->widthFactor:F

    add-float/2addr v4, p3

    add-float/2addr v4, v2

    add-int/lit8 v3, v3, 0x1

    move p3, v1

    .line 1313
    :goto_1
    iget v5, p1, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->position:I

    if-gt v3, v5, :cond_6

    iget-object v5, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge p3, v5, :cond_6

    .line 1314
    iget-object v5, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v5, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;

    .line 1315
    :goto_2
    iget v6, v5, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->position:I

    if-le v3, v6, :cond_1

    iget-object v6, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v6

    add-int/lit8 v6, v6, -0x1

    if-ge p3, v6, :cond_1

    add-int/lit8 p3, p3, 0x1

    .line 1317
    iget-object v5, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v5, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;

    goto :goto_2

    .line 1319
    :cond_1
    :goto_3
    iget v6, v5, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->position:I

    if-ge v3, v6, :cond_2

    .line 1322
    iget-object v6, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mAdapter:Landroidx/viewpager/widget/PagerAdapter;

    invoke-virtual {v6, v3}, Landroidx/viewpager/widget/PagerAdapter;->getPageWidth(I)F

    move-result v6

    add-float/2addr v6, v2

    add-float/2addr v4, v6

    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    .line 1325
    :cond_2
    iput v4, v5, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->offset:F

    .line 1326
    iget v5, v5, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->widthFactor:F

    add-float/2addr v5, v2

    add-float/2addr v4, v5

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 1328
    :cond_3
    iget v4, p1, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->position:I

    if-le v3, v4, :cond_6

    .line 1329
    iget-object v4, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    .line 1331
    iget p3, p3, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->offset:F

    add-int/lit8 v3, v3, -0x1

    .line 1333
    :goto_4
    iget v5, p1, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->position:I

    if-lt v3, v5, :cond_6

    if-ltz v4, :cond_6

    .line 1334
    iget-object v5, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;

    .line 1335
    :goto_5
    iget v6, v5, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->position:I

    if-ge v3, v6, :cond_4

    if-lez v4, :cond_4

    add-int/lit8 v4, v4, -0x1

    .line 1337
    iget-object v5, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;

    goto :goto_5

    .line 1339
    :cond_4
    :goto_6
    iget v6, v5, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->position:I

    if-le v3, v6, :cond_5

    .line 1342
    iget-object v6, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mAdapter:Landroidx/viewpager/widget/PagerAdapter;

    invoke-virtual {v6, v3}, Landroidx/viewpager/widget/PagerAdapter;->getPageWidth(I)F

    move-result v6

    add-float/2addr v6, v2

    sub-float/2addr p3, v6

    add-int/lit8 v3, v3, -0x1

    goto :goto_6

    .line 1345
    :cond_5
    iget v6, v5, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->widthFactor:F

    add-float/2addr v6, v2

    sub-float/2addr p3, v6

    .line 1346
    iput p3, v5, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->offset:F

    add-int/lit8 v3, v3, -0x1

    goto :goto_4

    .line 1352
    :cond_6
    iget-object p3, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mItems:Ljava/util/ArrayList;

    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    move-result p3

    .line 1353
    iget v3, p1, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->offset:F

    .line 1354
    iget v4, p1, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->position:I

    add-int/lit8 v4, v4, -0x1

    .line 1355
    iget v5, p1, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->position:I

    if-nez v5, :cond_7

    iget v5, p1, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->offset:F

    goto :goto_7

    :cond_7
    const v5, -0x800001

    :goto_7
    iput v5, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mFirstOffset:F

    .line 1356
    iget v5, p1, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->position:I

    add-int/lit8 v0, v0, -0x1

    const/high16 v6, 0x3f800000    # 1.0f

    if-ne v5, v0, :cond_8

    iget v5, p1, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->offset:F

    iget v7, p1, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->widthFactor:F

    add-float/2addr v5, v7

    sub-float/2addr v5, v6

    goto :goto_8

    :cond_8
    const v5, 0x7f7fffff    # Float.MAX_VALUE

    :goto_8
    iput v5, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mLastOffset:F

    add-int/lit8 v5, p2, -0x1

    :goto_9
    if-ltz v5, :cond_b

    .line 1360
    iget-object v7, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v7, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;

    .line 1361
    :goto_a
    iget v8, v7, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->position:I

    if-le v4, v8, :cond_9

    .line 1362
    iget-object v8, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mAdapter:Landroidx/viewpager/widget/PagerAdapter;

    add-int/lit8 v9, v4, -0x1

    invoke-virtual {v8, v4}, Landroidx/viewpager/widget/PagerAdapter;->getPageWidth(I)F

    move-result v4

    add-float/2addr v4, v2

    sub-float/2addr v3, v4

    move v4, v9

    goto :goto_a

    .line 1364
    :cond_9
    iget v8, v7, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->widthFactor:F

    add-float/2addr v8, v2

    sub-float/2addr v3, v8

    .line 1365
    iput v3, v7, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->offset:F

    .line 1366
    iget v7, v7, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->position:I

    if-nez v7, :cond_a

    iput v3, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mFirstOffset:F

    :cond_a
    add-int/lit8 v5, v5, -0x1

    add-int/lit8 v4, v4, -0x1

    goto :goto_9

    .line 1368
    :cond_b
    iget v3, p1, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->offset:F

    iget v4, p1, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->widthFactor:F

    add-float/2addr v3, v4

    add-float/2addr v3, v2

    .line 1369
    iget p1, p1, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->position:I

    add-int/lit8 p1, p1, 0x1

    add-int/lit8 p2, p2, 0x1

    :goto_b
    if-ge p2, p3, :cond_e

    .line 1372
    iget-object v4, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v4, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;

    .line 1373
    :goto_c
    iget v5, v4, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->position:I

    if-ge p1, v5, :cond_c

    .line 1374
    iget-object v5, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mAdapter:Landroidx/viewpager/widget/PagerAdapter;

    add-int/lit8 v7, p1, 0x1

    invoke-virtual {v5, p1}, Landroidx/viewpager/widget/PagerAdapter;->getPageWidth(I)F

    move-result p1

    add-float/2addr p1, v2

    add-float/2addr v3, p1

    move p1, v7

    goto :goto_c

    .line 1376
    :cond_c
    iget v5, v4, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->position:I

    if-ne v5, v0, :cond_d

    .line 1377
    iget v5, v4, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->widthFactor:F

    add-float/2addr v5, v3

    sub-float/2addr v5, v6

    iput v5, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mLastOffset:F

    .line 1379
    :cond_d
    iput v3, v4, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->offset:F

    .line 1380
    iget v4, v4, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->widthFactor:F

    add-float/2addr v4, v2

    add-float/2addr v3, v4

    add-int/lit8 p2, p2, 0x1

    add-int/lit8 p1, p1, 0x1

    goto :goto_b

    .line 1383
    :cond_e
    iput-boolean v1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mNeedCalculatePageOffsets:Z

    return-void
.end method

.method private completeScroll(Z)V
    .locals 7

    .line 1973
    iget v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mScrollState:I

    const/4 v1, 0x2

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ne v0, v1, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v3

    :goto_0
    if-eqz v0, :cond_2

    .line 1976
    invoke-direct {p0, v3}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->setScrollingCacheEnabled(Z)V

    .line 1977
    iget-object v1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mScroller:Landroid/widget/Scroller;

    invoke-virtual {v1}, Landroid/widget/Scroller;->isFinished()Z

    move-result v1

    if-nez v1, :cond_2

    .line 1979
    iget-object v1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mScroller:Landroid/widget/Scroller;

    invoke-virtual {v1}, Landroid/widget/Scroller;->abortAnimation()V

    .line 1980
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getScrollX()I

    move-result v1

    .line 1981
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getScrollY()I

    move-result v4

    .line 1982
    iget-object v5, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mScroller:Landroid/widget/Scroller;

    invoke-virtual {v5}, Landroid/widget/Scroller;->getCurrX()I

    move-result v5

    .line 1983
    iget-object v6, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mScroller:Landroid/widget/Scroller;

    invoke-virtual {v6}, Landroid/widget/Scroller;->getCurrY()I

    move-result v6

    if-ne v1, v5, :cond_1

    if-eq v4, v6, :cond_2

    .line 1985
    :cond_1
    invoke-virtual {p0, v5, v6}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->scrollTo(II)V

    if-eq v5, v1, :cond_2

    .line 1987
    invoke-direct {p0, v5}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->pageScrolled(I)Z

    .line 1992
    :cond_2
    iput-boolean v3, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mPopulatePending:Z

    move v1, v3

    .line 1993
    :goto_1
    iget-object v4, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v1, v4, :cond_4

    .line 1994
    iget-object v4, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;

    .line 1995
    iget-boolean v5, v4, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->scrolling:Z

    if-eqz v5, :cond_3

    .line 1997
    iput-boolean v3, v4, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->scrolling:Z

    move v0, v2

    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_4
    if-eqz v0, :cond_6

    if-eqz p1, :cond_5

    .line 2002
    iget-object p1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mEndScrollRunnable:Ljava/lang/Runnable;

    invoke-static {p0, p1}, Landroidx/core/view/ViewCompat;->postOnAnimation(Landroid/view/View;Ljava/lang/Runnable;)V

    return-void

    .line 2004
    :cond_5
    iget-object p1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mEndScrollRunnable:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_6
    return-void
.end method

.method private determineTargetPage(IFII)I
    .locals 1

    .line 2402
    invoke-static {p4}, Ljava/lang/Math;->abs(I)I

    move-result p4

    iget v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mFlingDistance:I

    if-le p4, v0, :cond_1

    invoke-static {p3}, Ljava/lang/Math;->abs(I)I

    move-result p4

    iget v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mMinimumVelocity:I

    if-le p4, v0, :cond_1

    if-lez p3, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 p1, p1, 0x1

    goto :goto_1

    .line 2405
    :cond_1
    iget p3, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mCurItem:I

    if-lt p1, p3, :cond_2

    const p3, 0x3ecccccd    # 0.4f

    goto :goto_0

    :cond_2
    const p3, 0x3f19999a    # 0.6f

    :goto_0
    add-float/2addr p2, p3

    float-to-int p2, p2

    add-int/2addr p1, p2

    .line 2409
    :goto_1
    iget-object p2, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mItems:Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p2

    if-lez p2, :cond_3

    .line 2410
    iget-object p2, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mItems:Ljava/util/ArrayList;

    const/4 p3, 0x0

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;

    .line 2411
    iget-object p3, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mItems:Ljava/util/ArrayList;

    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    move-result p4

    add-int/lit8 p4, p4, -0x1

    invoke-virtual {p3, p4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;

    .line 2414
    iget p2, p2, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->position:I

    iget p3, p3, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->position:I

    invoke-static {p1, p3}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    :cond_3
    return p1
.end method

.method private dispatchOnPageScrolled(IFI)V
    .locals 3

    .line 1922
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mOnPageChangeListener:Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$OnPageChangeListener;

    if-eqz v0, :cond_0

    .line 1923
    invoke-interface {v0, p1, p2, p3}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$OnPageChangeListener;->onPageScrolled(IFI)V

    .line 1925
    :cond_0
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mOnPageChangeListeners:Ljava/util/List;

    if-eqz v0, :cond_2

    .line 1926
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    .line 1927
    iget-object v2, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mOnPageChangeListeners:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$OnPageChangeListener;

    if-eqz v2, :cond_1

    .line 1929
    invoke-interface {v2, p1, p2, p3}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$OnPageChangeListener;->onPageScrolled(IFI)V

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1933
    :cond_2
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mInternalPageChangeListener:Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$OnPageChangeListener;

    if-eqz v0, :cond_3

    .line 1934
    invoke-interface {v0, p1, p2, p3}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$OnPageChangeListener;->onPageScrolled(IFI)V

    :cond_3
    return-void
.end method

.method private dispatchOnPageSelected(I)V
    .locals 3

    .line 1939
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mOnPageChangeListener:Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$OnPageChangeListener;

    if-eqz v0, :cond_0

    .line 1940
    invoke-interface {v0, p1}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$OnPageChangeListener;->onPageSelected(I)V

    .line 1942
    :cond_0
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mOnPageChangeListeners:Ljava/util/List;

    if-eqz v0, :cond_2

    .line 1943
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    .line 1944
    iget-object v2, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mOnPageChangeListeners:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$OnPageChangeListener;

    if-eqz v2, :cond_1

    .line 1946
    invoke-interface {v2, p1}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$OnPageChangeListener;->onPageSelected(I)V

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1950
    :cond_2
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mInternalPageChangeListener:Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$OnPageChangeListener;

    if-eqz v0, :cond_3

    .line 1951
    invoke-interface {v0, p1}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$OnPageChangeListener;->onPageSelected(I)V

    :cond_3
    return-void
.end method

.method private dispatchOnScrollStateChanged(I)V
    .locals 3

    .line 1956
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mOnPageChangeListener:Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$OnPageChangeListener;

    if-eqz v0, :cond_0

    .line 1957
    invoke-interface {v0, p1}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$OnPageChangeListener;->onPageScrollStateChanged(I)V

    .line 1959
    :cond_0
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mOnPageChangeListeners:Ljava/util/List;

    if-eqz v0, :cond_2

    .line 1960
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    .line 1961
    iget-object v2, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mOnPageChangeListeners:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$OnPageChangeListener;

    if-eqz v2, :cond_1

    .line 1963
    invoke-interface {v2, p1}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$OnPageChangeListener;->onPageScrollStateChanged(I)V

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1967
    :cond_2
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mInternalPageChangeListener:Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$OnPageChangeListener;

    if-eqz v0, :cond_3

    .line 1968
    invoke-interface {v0, p1}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$OnPageChangeListener;->onPageScrollStateChanged(I)V

    :cond_3
    return-void
.end method

.method private enableLayers(Z)V
    .locals 6

    .line 2014
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_1

    if-eqz p1, :cond_0

    const/4 v3, 0x2

    goto :goto_1

    :cond_0
    move v3, v1

    .line 2018
    :goto_1
    invoke-virtual {p0, v2}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    const/4 v5, 0x0

    invoke-static {v4, v3, v5}, Landroidx/core/view/ViewCompat;->setLayerType(Landroid/view/View;ILandroid/graphics/Paint;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private endDrag()V
    .locals 1

    const/4 v0, 0x0

    .line 2656
    iput-boolean v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mIsBeingDragged:Z

    .line 2657
    iput-boolean v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mIsUnableToDrag:Z

    .line 2659
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mVelocityTracker:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_0

    .line 2660
    invoke-virtual {v0}, Landroid/view/VelocityTracker;->recycle()V

    const/4 v0, 0x0

    .line 2661
    iput-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mVelocityTracker:Landroid/view/VelocityTracker;

    :cond_0
    return-void
.end method

.method private getChildRectInPagerCoordinates(Landroid/graphics/Rect;Landroid/view/View;)Landroid/graphics/Rect;
    .locals 2

    if-nez p1, :cond_0

    .line 2852
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    :cond_0
    if-nez p2, :cond_1

    const/4 p2, 0x0

    .line 2855
    invoke-virtual {p1, p2, p2, p2, p2}, Landroid/graphics/Rect;->set(IIII)V

    return-object p1

    .line 2858
    :cond_1
    invoke-virtual {p2}, Landroid/view/View;->getLeft()I

    move-result v0

    iput v0, p1, Landroid/graphics/Rect;->left:I

    .line 2859
    invoke-virtual {p2}, Landroid/view/View;->getRight()I

    move-result v0

    iput v0, p1, Landroid/graphics/Rect;->right:I

    .line 2860
    invoke-virtual {p2}, Landroid/view/View;->getTop()I

    move-result v0

    iput v0, p1, Landroid/graphics/Rect;->top:I

    .line 2861
    invoke-virtual {p2}, Landroid/view/View;->getBottom()I

    move-result v0

    iput v0, p1, Landroid/graphics/Rect;->bottom:I

    .line 2863
    invoke-virtual {p2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p2

    .line 2864
    :goto_0
    instance-of v0, p2, Landroid/view/ViewGroup;

    if-eqz v0, :cond_2

    if-eq p2, p0, :cond_2

    .line 2865
    check-cast p2, Landroid/view/ViewGroup;

    .line 2866
    iget v0, p1, Landroid/graphics/Rect;->left:I

    invoke-virtual {p2}, Landroid/view/ViewGroup;->getLeft()I

    move-result v1

    add-int/2addr v0, v1

    iput v0, p1, Landroid/graphics/Rect;->left:I

    .line 2867
    iget v0, p1, Landroid/graphics/Rect;->right:I

    invoke-virtual {p2}, Landroid/view/ViewGroup;->getRight()I

    move-result v1

    add-int/2addr v0, v1

    iput v0, p1, Landroid/graphics/Rect;->right:I

    .line 2868
    iget v0, p1, Landroid/graphics/Rect;->top:I

    invoke-virtual {p2}, Landroid/view/ViewGroup;->getTop()I

    move-result v1

    add-int/2addr v0, v1

    iput v0, p1, Landroid/graphics/Rect;->top:I

    .line 2869
    iget v0, p1, Landroid/graphics/Rect;->bottom:I

    invoke-virtual {p2}, Landroid/view/ViewGroup;->getBottom()I

    move-result v1

    add-int/2addr v0, v1

    iput v0, p1, Landroid/graphics/Rect;->bottom:I

    .line 2871
    invoke-virtual {p2}, Landroid/view/ViewGroup;->getParent()Landroid/view/ViewParent;

    move-result-object p2

    goto :goto_0

    :cond_2
    return-object p1
.end method

.method private getClientWidth()I
    .locals 2

    .line 614
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getMeasuredWidth()I

    move-result v0

    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getPaddingLeft()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getPaddingRight()I

    move-result v1

    sub-int/2addr v0, v1

    return v0
.end method

.method private infoForCurrentScrollPosition()Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;
    .locals 12

    .line 2359
    invoke-direct {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getClientWidth()I

    move-result v0

    const/4 v1, 0x0

    if-lez v0, :cond_0

    .line 2360
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getScrollX()I

    move-result v2

    int-to-float v2, v2

    int-to-float v3, v0

    div-float/2addr v2, v3

    goto :goto_0

    :cond_0
    move v2, v1

    :goto_0
    if-lez v0, :cond_1

    .line 2361
    iget v3, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mPageMargin:I

    int-to-float v3, v3

    int-to-float v0, v0

    div-float/2addr v3, v0

    goto :goto_1

    :cond_1
    move v3, v1

    :goto_1
    const/4 v0, 0x0

    const/4 v4, -0x1

    const/4 v5, 0x1

    const/4 v6, 0x0

    move v8, v0

    move v9, v5

    move-object v7, v6

    move v6, v4

    move v4, v1

    .line 2368
    :goto_2
    iget-object v10, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v10

    if-ge v8, v10, :cond_6

    .line 2369
    iget-object v10, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v10, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;

    if-nez v9, :cond_2

    .line 2371
    iget v11, v10, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->position:I

    add-int/2addr v6, v5

    if-eq v11, v6, :cond_2

    .line 2373
    iget-object v10, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mTempItem:Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;

    add-float/2addr v1, v4

    add-float/2addr v1, v3

    .line 2374
    iput v1, v10, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->offset:F

    .line 2375
    iput v6, v10, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->position:I

    .line 2376
    iget-object v1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mAdapter:Landroidx/viewpager/widget/PagerAdapter;

    iget v4, v10, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->position:I

    invoke-virtual {v1, v4}, Landroidx/viewpager/widget/PagerAdapter;->getPageWidth(I)F

    move-result v1

    iput v1, v10, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->widthFactor:F

    add-int/lit8 v8, v8, -0x1

    :cond_2
    move-object v6, v10

    .line 2379
    iget v1, v6, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->offset:F

    .line 2382
    iget v4, v6, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->widthFactor:F

    add-float/2addr v4, v1

    add-float/2addr v4, v3

    if-nez v9, :cond_3

    cmpl-float v9, v2, v1

    if-ltz v9, :cond_6

    :cond_3
    cmpg-float v4, v2, v4

    if-ltz v4, :cond_5

    .line 2384
    iget-object v4, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    sub-int/2addr v4, v5

    if-ne v8, v4, :cond_4

    goto :goto_3

    .line 2391
    :cond_4
    iget v4, v6, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->position:I

    .line 2393
    iget v7, v6, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->widthFactor:F

    add-int/lit8 v8, v8, 0x1

    move-object v9, v6

    move v6, v4

    move v4, v7

    move-object v7, v9

    move v9, v0

    goto :goto_2

    :cond_5
    :goto_3
    return-object v6

    :cond_6
    return-object v7
.end method

.method private static isDecorView(Landroid/view/View;)Z
    .locals 1

    .line 1497
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    .line 1498
    const-class v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$DecorView;

    invoke-virtual {p0, v0}, Ljava/lang/Class;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private isGutterDrag(FF)Z
    .locals 3

    .line 2010
    iget v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mGutterSize:I

    int-to-float v0, v0

    cmpg-float v0, p1, v0

    const/4 v1, 0x0

    if-gez v0, :cond_0

    cmpl-float v0, p2, v1

    if-gtz v0, :cond_1

    :cond_0
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getWidth()I

    move-result v0

    iget v2, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mGutterSize:I

    sub-int/2addr v0, v2

    int-to-float v0, v0

    cmpl-float p1, p1, v0

    if-lez p1, :cond_2

    cmpg-float p1, p2, v1

    if-gez p1, :cond_2

    :cond_1
    const/4 p1, 0x1

    return p1

    :cond_2
    const/4 p1, 0x0

    return p1
.end method

.method private onSecondaryPointerUp(Landroid/view/MotionEvent;)V
    .locals 3

    .line 2641
    invoke-static {p1}, Landroidx/core/view/MotionEventCompat;->getActionIndex(Landroid/view/MotionEvent;)I

    move-result v0

    .line 2642
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v1

    .line 2643
    iget v2, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mActivePointerId:I

    if-ne v1, v2, :cond_1

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 2647
    :goto_0
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getX(I)F

    move-result v1

    iput v1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mLastMotionX:F

    .line 2648
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result p1

    iput p1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mActivePointerId:I

    .line 2649
    iget-object p1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mVelocityTracker:Landroid/view/VelocityTracker;

    if-eqz p1, :cond_1

    .line 2650
    invoke-virtual {p1}, Landroid/view/VelocityTracker;->clear()V

    :cond_1
    return-void
.end method

.method private pageScrolled(I)Z
    .locals 7

    .line 1817
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const-string v1, "onPageScrolled did not call superclass implementation"

    const/4 v2, 0x0

    if-nez v0, :cond_2

    .line 1818
    iget-boolean p1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mFirstLayout:Z

    if-eqz p1, :cond_0

    return v2

    .line 1823
    :cond_0
    iput-boolean v2, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mCalledSuper:Z

    const/4 p1, 0x0

    .line 1824
    invoke-virtual {p0, v2, p1, v2}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->onPageScrolled(IFI)V

    .line 1825
    iget-boolean p1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mCalledSuper:Z

    if-eqz p1, :cond_1

    return v2

    .line 1826
    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 1831
    :cond_2
    invoke-direct {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->infoForCurrentScrollPosition()Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;

    move-result-object v0

    .line 1832
    invoke-direct {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getClientWidth()I

    move-result v3

    .line 1833
    iget v4, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mPageMargin:I

    add-int v5, v3, v4

    int-to-float v4, v4

    int-to-float v3, v3

    div-float/2addr v4, v3

    .line 1835
    iget v6, v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->position:I

    int-to-float p1, p1

    div-float/2addr p1, v3

    .line 1836
    iget v3, v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->offset:F

    sub-float/2addr p1, v3

    iget v0, v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->widthFactor:F

    add-float/2addr v0, v4

    div-float/2addr p1, v0

    int-to-float v0, v5

    mul-float/2addr v0, p1

    float-to-int v0, v0

    .line 1840
    iput-boolean v2, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mCalledSuper:Z

    .line 1841
    invoke-virtual {p0, v6, p1, v0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->onPageScrolled(IFI)V

    .line 1842
    iget-boolean p1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mCalledSuper:Z

    if-eqz p1, :cond_3

    const/4 p1, 0x1

    return p1

    .line 1843
    :cond_3
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private performDrag(F)Z
    .locals 9

    .line 2310
    iget v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mLastMotionX:F

    sub-float/2addr v0, p1

    .line 2311
    iput p1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mLastMotionX:F

    .line 2313
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getScrollX()I

    move-result p1

    int-to-float p1, p1

    add-float/2addr p1, v0

    .line 2315
    invoke-direct {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getClientWidth()I

    move-result v0

    int-to-float v0, v0

    .line 2317
    iget v1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mFirstOffset:F

    mul-float/2addr v1, v0

    .line 2318
    iget v2, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mLastOffset:F

    mul-float/2addr v2, v0

    .line 2322
    iget-object v3, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mItems:Ljava/util/ArrayList;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;

    .line 2323
    iget-object v5, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v6

    const/4 v7, 0x1

    sub-int/2addr v6, v7

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;

    .line 2324
    iget v6, v3, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->position:I

    if-eqz v6, :cond_0

    .line 2326
    iget v1, v3, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->offset:F

    mul-float/2addr v1, v0

    move v3, v4

    goto :goto_0

    :cond_0
    move v3, v7

    .line 2328
    :goto_0
    iget v6, v5, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->position:I

    iget-object v8, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mAdapter:Landroidx/viewpager/widget/PagerAdapter;

    invoke-virtual {v8}, Landroidx/viewpager/widget/PagerAdapter;->getCount()I

    move-result v8

    sub-int/2addr v8, v7

    if-eq v6, v8, :cond_1

    .line 2330
    iget v2, v5, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->offset:F

    mul-float/2addr v2, v0

    move v7, v4

    :cond_1
    cmpg-float v5, p1, v1

    if-gez v5, :cond_3

    if-eqz v3, :cond_2

    sub-float p1, v1, p1

    .line 2336
    iget-object v2, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mLeftEdge:Landroidx/core/widget/EdgeEffectCompat;

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    div-float/2addr p1, v0

    invoke-virtual {v2, p1}, Landroidx/core/widget/EdgeEffectCompat;->onPull(F)Z

    move-result v4

    :cond_2
    move p1, v1

    goto :goto_1

    :cond_3
    cmpl-float v1, p1, v2

    if-lez v1, :cond_5

    if-eqz v7, :cond_4

    sub-float/2addr p1, v2

    .line 2342
    iget-object v1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mRightEdge:Landroidx/core/widget/EdgeEffectCompat;

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    div-float/2addr p1, v0

    invoke-virtual {v1, p1}, Landroidx/core/widget/EdgeEffectCompat;->onPull(F)Z

    move-result p1

    move v4, p1

    :cond_4
    move p1, v2

    .line 2347
    :cond_5
    :goto_1
    iget v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mLastMotionX:F

    float-to-int v1, p1

    int-to-float v2, v1

    sub-float/2addr p1, v2

    add-float/2addr v0, p1

    iput v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mLastMotionX:F

    .line 2348
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getScrollY()I

    move-result p1

    invoke-virtual {p0, v1, p1}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->scrollTo(II)V

    .line 2349
    invoke-direct {p0, v1}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->pageScrolled(I)Z

    return v4
.end method

.method private recomputeScrollPosition(IIII)V
    .locals 1

    if-lez p2, :cond_1

    .line 1654
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 1655
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mScroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->isFinished()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1656
    iget-object p1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mScroller:Landroid/widget/Scroller;

    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getCurrentItem()I

    move-result p2

    invoke-direct {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getClientWidth()I

    move-result p3

    mul-int/2addr p2, p3

    invoke-virtual {p1, p2}, Landroid/widget/Scroller;->setFinalX(I)V

    return-void

    .line 1658
    :cond_0
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getPaddingLeft()I

    move-result v0

    sub-int/2addr p1, v0

    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getPaddingRight()I

    move-result v0

    sub-int/2addr p1, v0

    add-int/2addr p1, p3

    .line 1659
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getPaddingLeft()I

    move-result p3

    sub-int/2addr p2, p3

    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getPaddingRight()I

    move-result p3

    sub-int/2addr p2, p3

    add-int/2addr p2, p4

    .line 1661
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getScrollX()I

    move-result p3

    int-to-float p3, p3

    int-to-float p2, p2

    div-float/2addr p3, p2

    int-to-float p1, p1

    mul-float/2addr p3, p1

    float-to-int p1, p3

    .line 1665
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getScrollY()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->scrollTo(II)V

    return-void

    .line 1668
    :cond_1
    iget p2, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mCurItem:I

    invoke-virtual {p0, p2}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->infoForPosition(I)Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;

    move-result-object p2

    if-eqz p2, :cond_2

    .line 1669
    iget p2, p2, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->offset:F

    iget p3, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mLastOffset:F

    invoke-static {p2, p3}, Ljava/lang/Math;->min(FF)F

    move-result p2

    goto :goto_0

    :cond_2
    const/4 p2, 0x0

    .line 1671
    :goto_0
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getPaddingLeft()I

    move-result p3

    sub-int/2addr p1, p3

    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getPaddingRight()I

    move-result p3

    sub-int/2addr p1, p3

    int-to-float p1, p1

    mul-float/2addr p2, p1

    float-to-int p1, p2

    .line 1672
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getScrollX()I

    move-result p2

    if-eq p1, p2, :cond_3

    const/4 p2, 0x0

    .line 1673
    invoke-direct {p0, p2}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->completeScroll(Z)V

    .line 1674
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getScrollY()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->scrollTo(II)V

    :cond_3
    return-void
.end method

.method private removeNonDecorViews()V
    .locals 2

    const/4 v0, 0x0

    .line 570
    :goto_0
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 571
    invoke-virtual {p0, v0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 572
    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$LayoutParams;

    .line 573
    iget-boolean v1, v1, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$LayoutParams;->isDecor:Z

    if-nez v1, :cond_0

    .line 574
    invoke-virtual {p0, v0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->removeViewAt(I)V

    add-int/lit8 v0, v0, -0x1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private requestParentDisallowInterceptTouchEvent(Z)V
    .locals 1

    .line 2301
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2303
    invoke-interface {v0, p1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    :cond_0
    return-void
.end method

.method private resetTouch()Z
    .locals 2

    const/4 v0, -0x1

    .line 2294
    iput v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mActivePointerId:I

    .line 2295
    invoke-direct {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->endDrag()V

    .line 2296
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mLeftEdge:Landroidx/core/widget/EdgeEffectCompat;

    invoke-virtual {v0}, Landroidx/core/widget/EdgeEffectCompat;->onRelease()Z

    move-result v0

    iget-object v1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mRightEdge:Landroidx/core/widget/EdgeEffectCompat;

    invoke-virtual {v1}, Landroidx/core/widget/EdgeEffectCompat;->onRelease()Z

    move-result v1

    or-int/2addr v0, v1

    return v0
.end method

.method private scrollToItem(IZIZ)V
    .locals 5

    .line 690
    invoke-virtual {p0, p1}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->infoForPosition(I)Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 693
    invoke-direct {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getClientWidth()I

    move-result v2

    int-to-float v2, v2

    .line 694
    iget v3, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mFirstOffset:F

    iget v0, v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->offset:F

    iget v4, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mLastOffset:F

    .line 695
    invoke-static {v0, v4}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 694
    invoke-static {v3, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    mul-float/2addr v2, v0

    float-to-int v0, v2

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    if-eqz p2, :cond_2

    .line 698
    invoke-virtual {p0, v0, v1, p3}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->smoothScrollTo(III)V

    if-eqz p4, :cond_1

    .line 700
    invoke-direct {p0, p1}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->dispatchOnPageSelected(I)V

    :cond_1
    return-void

    :cond_2
    if-eqz p4, :cond_3

    .line 704
    invoke-direct {p0, p1}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->dispatchOnPageSelected(I)V

    .line 706
    :cond_3
    invoke-direct {p0, v1}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->completeScroll(Z)V

    .line 707
    invoke-virtual {p0, v0, v1}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->scrollTo(II)V

    .line 708
    invoke-direct {p0, v0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->pageScrolled(I)Z

    return-void
.end method

.method private setScrollState(I)V
    .locals 1

    .line 501
    iget v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mScrollState:I

    if-ne v0, p1, :cond_0

    return-void

    .line 505
    :cond_0
    iput p1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mScrollState:I

    .line 506
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mPageTransformer:Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$PageTransformer;

    if-eqz v0, :cond_2

    if-eqz p1, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 508
    :goto_0
    invoke-direct {p0, v0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->enableLayers(Z)V

    .line 510
    :cond_2
    invoke-direct {p0, p1}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->dispatchOnScrollStateChanged(I)V

    return-void
.end method

.method private setScrollingCacheEnabled(Z)V
    .locals 1

    .line 2666
    iget-boolean v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mScrollingCacheEnabled:Z

    if-eq v0, p1, :cond_0

    .line 2667
    iput-boolean p1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mScrollingCacheEnabled:Z

    :cond_0
    return-void
.end method

.method private sortChildDrawingOrder()V
    .locals 4

    .line 1285
    iget v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mDrawingOrder:I

    if-eqz v0, :cond_2

    .line 1286
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mDrawingOrderedChildren:Ljava/util/ArrayList;

    if-nez v0, :cond_0

    .line 1287
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mDrawingOrderedChildren:Ljava/util/ArrayList;

    goto :goto_0

    .line 1289
    :cond_0
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 1291
    :goto_0
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_1
    if-ge v1, v0, :cond_1

    .line 1293
    invoke-virtual {p0, v1}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 1294
    iget-object v3, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mDrawingOrderedChildren:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 1296
    :cond_1
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mDrawingOrderedChildren:Ljava/util/ArrayList;

    sget-object v1, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->sPositionComparator:Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ViewPositionComparator;

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    :cond_2
    return-void
.end method


# virtual methods
.method public addFocusables(Ljava/util/ArrayList;II)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;II)V"
        }
    .end annotation

    .line 2897
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    .line 2899
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getDescendantFocusability()I

    move-result v1

    const/high16 v2, 0x60000

    if-eq v1, v2, :cond_1

    const/4 v2, 0x0

    .line 2902
    :goto_0
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getChildCount()I

    move-result v3

    if-ge v2, v3, :cond_1

    .line 2903
    invoke-virtual {p0, v2}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 2904
    invoke-virtual {v3}, Landroid/view/View;->getVisibility()I

    move-result v4

    if-nez v4, :cond_0

    .line 2905
    invoke-virtual {p0, v3}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->infoForChild(Landroid/view/View;)Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;

    move-result-object v4

    if-eqz v4, :cond_0

    .line 2906
    iget v4, v4, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->position:I

    iget v5, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mCurItem:I

    if-ne v4, v5, :cond_0

    .line 2907
    invoke-virtual {v3, p1, p2, p3}, Landroid/view/View;->addFocusables(Ljava/util/ArrayList;II)V

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/high16 p2, 0x40000

    if-ne v1, p2, :cond_2

    .line 2918
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p2

    if-ne v0, p2, :cond_5

    .line 2921
    :cond_2
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->isFocusable()Z

    move-result p2

    if-nez p2, :cond_3

    goto :goto_1

    :cond_3
    const/4 p2, 0x1

    and-int/2addr p3, p2

    if-ne p3, p2, :cond_4

    .line 2925
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->isInTouchMode()Z

    move-result p2

    if-eqz p2, :cond_4

    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->isFocusableInTouchMode()Z

    move-result p2

    if-nez p2, :cond_4

    goto :goto_1

    :cond_4
    if-eqz p1, :cond_5

    .line 2929
    invoke-virtual {p1, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_5
    :goto_1
    return-void
.end method

.method addNewItem(II)Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;
    .locals 2

    .line 1011
    new-instance v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;

    invoke-direct {v0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;-><init>()V

    .line 1012
    iput p1, v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->position:I

    .line 1013
    iget-object v1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mAdapter:Landroidx/viewpager/widget/PagerAdapter;

    invoke-virtual {v1, p0, p1}, Landroidx/viewpager/widget/PagerAdapter;->instantiateItem(Landroid/view/ViewGroup;I)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->object:Ljava/lang/Object;

    .line 1014
    iget-object v1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mAdapter:Landroidx/viewpager/widget/PagerAdapter;

    invoke-virtual {v1, p1}, Landroidx/viewpager/widget/PagerAdapter;->getPageWidth(I)F

    move-result p1

    iput p1, v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->widthFactor:F

    if-ltz p2, :cond_1

    .line 1015
    iget-object p1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mItems:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-lt p2, p1, :cond_0

    goto :goto_0

    .line 1018
    :cond_0
    iget-object p1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mItems:Ljava/util/ArrayList;

    invoke-virtual {p1, p2, v0}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    return-object v0

    .line 1016
    :cond_1
    :goto_0
    iget-object p1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mItems:Ljava/util/ArrayList;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method public addOnAdapterChangeListener(Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$OnAdapterChangeListener;)V
    .locals 1

    .line 595
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mAdapterChangeListeners:Ljava/util/List;

    if-nez v0, :cond_0

    .line 596
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mAdapterChangeListeners:Ljava/util/List;

    .line 598
    :cond_0
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mAdapterChangeListeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public addOnPageChangeListener(Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$OnPageChangeListener;)V
    .locals 1

    .line 737
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mOnPageChangeListeners:Ljava/util/List;

    if-nez v0, :cond_0

    .line 738
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mOnPageChangeListeners:Ljava/util/List;

    .line 740
    :cond_0
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mOnPageChangeListeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public addTouchables(Ljava/util/ArrayList;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 2942
    :goto_0
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 2943
    invoke-virtual {p0, v0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 2944
    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v2

    if-nez v2, :cond_0

    .line 2945
    invoke-virtual {p0, v1}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->infoForChild(Landroid/view/View;)Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 2946
    iget v2, v2, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->position:I

    iget v3, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mCurItem:I

    if-ne v2, v3, :cond_0

    .line 2947
    invoke-virtual {v1, p1}, Landroid/view/View;->addTouchables(Ljava/util/ArrayList;)V

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
    .locals 3

    .line 1471
    invoke-virtual {p0, p3}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->checkLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1472
    invoke-virtual {p0, p3}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->generateLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Landroid/view/ViewGroup$LayoutParams;

    move-result-object p3

    .line 1474
    :cond_0
    move-object v0, p3

    check-cast v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$LayoutParams;

    .line 1476
    iget-boolean v1, v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$LayoutParams;->isDecor:Z

    invoke-static {p1}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->isDecorView(Landroid/view/View;)Z

    move-result v2

    or-int/2addr v1, v2

    iput-boolean v1, v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$LayoutParams;->isDecor:Z

    .line 1477
    iget-boolean v1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mInLayout:Z

    if-eqz v1, :cond_3

    if-eqz v0, :cond_2

    .line 1478
    iget-boolean v1, v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$LayoutParams;->isDecor:Z

    if-nez v1, :cond_1

    goto :goto_0

    .line 1479
    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Cannot add pager decor view during layout"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    :goto_0
    const/4 v1, 0x1

    .line 1481
    iput-boolean v1, v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$LayoutParams;->needsMeasure:Z

    .line 1482
    invoke-virtual {p0, p1, p2, p3}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->addViewInLayout(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)Z

    return-void

    .line 1484
    :cond_3
    invoke-super {p0, p1, p2, p3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public arrowScroll(I)Z
    .locals 5

    .line 2785
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->findFocus()Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    if-ne v0, p0, :cond_0

    :goto_0
    move-object v0, v1

    goto :goto_3

    :cond_0
    if-eqz v0, :cond_4

    .line 2790
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    :goto_1
    instance-of v3, v2, Landroid/view/ViewGroup;

    if-eqz v3, :cond_2

    if-ne v2, p0, :cond_1

    goto :goto_3

    .line 2791
    :cond_1
    invoke-interface {v2}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    goto :goto_1

    .line 2799
    :cond_2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 2800
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2801
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    :goto_2
    instance-of v3, v0, Landroid/view/ViewGroup;

    if-eqz v3, :cond_3

    .line 2803
    const-string v3, " => "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2802
    invoke-interface {v0}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    goto :goto_2

    .line 2805
    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "arrowScroll tried to find focus based on non-child current focused view "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 2806
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2805
    const-string v2, "CustomViewPager"

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 2813
    :cond_4
    :goto_3
    invoke-static {}, Landroid/view/FocusFinder;->getInstance()Landroid/view/FocusFinder;

    move-result-object v1

    invoke-virtual {v1, p0, v0, p1}, Landroid/view/FocusFinder;->findNextFocus(Landroid/view/ViewGroup;Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    const/16 v2, 0x42

    const/16 v3, 0x11

    if-eqz v1, :cond_8

    if-eq v1, v0, :cond_8

    if-ne p1, v3, :cond_6

    .line 2819
    iget-object v2, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mTempRect:Landroid/graphics/Rect;

    invoke-direct {p0, v2, v1}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getChildRectInPagerCoordinates(Landroid/graphics/Rect;Landroid/view/View;)Landroid/graphics/Rect;

    move-result-object v2

    iget v2, v2, Landroid/graphics/Rect;->left:I

    .line 2820
    iget-object v3, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mTempRect:Landroid/graphics/Rect;

    invoke-direct {p0, v3, v0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getChildRectInPagerCoordinates(Landroid/graphics/Rect;Landroid/view/View;)Landroid/graphics/Rect;

    move-result-object v3

    iget v3, v3, Landroid/graphics/Rect;->left:I

    if-eqz v0, :cond_5

    if-lt v2, v3, :cond_5

    .line 2822
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->pageLeft()Z

    move-result v0

    goto :goto_6

    .line 2824
    :cond_5
    invoke-virtual {v1}, Landroid/view/View;->requestFocus()Z

    move-result v0

    goto :goto_6

    :cond_6
    if-ne p1, v2, :cond_a

    .line 2829
    iget-object v2, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mTempRect:Landroid/graphics/Rect;

    invoke-direct {p0, v2, v1}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getChildRectInPagerCoordinates(Landroid/graphics/Rect;Landroid/view/View;)Landroid/graphics/Rect;

    move-result-object v2

    iget v2, v2, Landroid/graphics/Rect;->left:I

    .line 2830
    iget-object v3, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mTempRect:Landroid/graphics/Rect;

    invoke-direct {p0, v3, v0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getChildRectInPagerCoordinates(Landroid/graphics/Rect;Landroid/view/View;)Landroid/graphics/Rect;

    move-result-object v3

    iget v3, v3, Landroid/graphics/Rect;->left:I

    if-eqz v0, :cond_7

    if-gt v2, v3, :cond_7

    .line 2832
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->pageRight()Z

    move-result v0

    goto :goto_6

    .line 2834
    :cond_7
    invoke-virtual {v1}, Landroid/view/View;->requestFocus()Z

    move-result v0

    goto :goto_6

    :cond_8
    if-eq p1, v3, :cond_c

    const/4 v0, 0x1

    if-ne p1, v0, :cond_9

    goto :goto_5

    :cond_9
    if-eq p1, v2, :cond_b

    const/4 v0, 0x2

    if-ne p1, v0, :cond_a

    goto :goto_4

    :cond_a
    const/4 v0, 0x0

    goto :goto_6

    .line 2842
    :cond_b
    :goto_4
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->pageRight()Z

    move-result v0

    goto :goto_6

    .line 2839
    :cond_c
    :goto_5
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->pageLeft()Z

    move-result v0

    :goto_6
    if-eqz v0, :cond_d

    .line 2845
    invoke-static {p1}, Landroid/view/SoundEffectConstants;->getContantForFocusDirection(I)I

    move-result p1

    invoke-virtual {p0, p1}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->playSoundEffect(I)V

    :cond_d
    return v0
.end method

.method public beginFakeDrag()Z
    .locals 10

    .line 2524
    iget-boolean v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mIsBeingDragged:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    const/4 v0, 0x1

    .line 2527
    iput-boolean v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mFakeDragging:Z

    .line 2528
    invoke-direct {p0, v0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->setScrollState(I)V

    const/4 v1, 0x0

    .line 2529
    iput v1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mLastMotionX:F

    iput v1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mInitialMotionX:F

    .line 2530
    iget-object v1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mVelocityTracker:Landroid/view/VelocityTracker;

    if-nez v1, :cond_1

    .line 2531
    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v1

    iput-object v1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mVelocityTracker:Landroid/view/VelocityTracker;

    goto :goto_0

    .line 2533
    :cond_1
    invoke-virtual {v1}, Landroid/view/VelocityTracker;->clear()V

    .line 2535
    :goto_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-wide v4, v2

    .line 2536
    invoke-static/range {v2 .. v9}, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;

    move-result-object v1

    .line 2537
    iget-object v4, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mVelocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v4, v1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 2538
    invoke-virtual {v1}, Landroid/view/MotionEvent;->recycle()V

    .line 2539
    iput-wide v2, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mFakeDragBeginTime:J

    return v0
.end method

.method protected canScroll(Landroid/view/View;ZIII)Z
    .locals 11

    .line 2715
    instance-of v0, p1, Landroid/view/ViewGroup;

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    .line 2716
    move-object v0, p1

    check-cast v0, Landroid/view/ViewGroup;

    .line 2717
    invoke-virtual {p1}, Landroid/view/View;->getScrollX()I

    move-result v2

    .line 2718
    invoke-virtual {p1}, Landroid/view/View;->getScrollY()I

    move-result v3

    .line 2719
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v4

    sub-int/2addr v4, v1

    :goto_0
    if-ltz v4, :cond_1

    .line 2724
    invoke-virtual {v0, v4}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    add-int v5, p4, v2

    .line 2725
    invoke-virtual {v6}, Landroid/view/View;->getLeft()I

    move-result v7

    if-lt v5, v7, :cond_0

    invoke-virtual {v6}, Landroid/view/View;->getRight()I

    move-result v7

    if-ge v5, v7, :cond_0

    add-int v7, p5, v3

    .line 2726
    invoke-virtual {v6}, Landroid/view/View;->getTop()I

    move-result v8

    if-lt v7, v8, :cond_0

    invoke-virtual {v6}, Landroid/view/View;->getBottom()I

    move-result v8

    if-ge v7, v8, :cond_0

    .line 2727
    invoke-virtual {v6}, Landroid/view/View;->getLeft()I

    move-result v8

    sub-int v9, v5, v8

    .line 2728
    invoke-virtual {v6}, Landroid/view/View;->getTop()I

    move-result v5

    sub-int v10, v7, v5

    const/4 v7, 0x1

    move-object v5, p0

    move v8, p3

    .line 2727
    invoke-virtual/range {v5 .. v10}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->canScroll(Landroid/view/View;ZIII)Z

    move-result v6

    if-eqz v6, :cond_0

    return v1

    :cond_0
    add-int/lit8 v4, v4, -0x1

    goto :goto_0

    :cond_1
    if-eqz p2, :cond_2

    neg-int p2, p3

    .line 2734
    invoke-static {p1, p2}, Landroidx/core/view/ViewCompat;->canScrollHorizontally(Landroid/view/View;I)Z

    move-result p1

    if-eqz p1, :cond_2

    return v1

    :cond_2
    const/4 p1, 0x0

    return p1
.end method

.method public canScrollHorizontally(I)Z
    .locals 4

    .line 2688
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mAdapter:Landroidx/viewpager/widget/PagerAdapter;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 2692
    :cond_0
    invoke-direct {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getClientWidth()I

    move-result v0

    .line 2693
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getScrollX()I

    move-result v2

    const/4 v3, 0x1

    if-gez p1, :cond_2

    int-to-float p1, v0

    .line 2695
    iget v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mFirstOffset:F

    mul-float/2addr p1, v0

    float-to-int p1, p1

    if-le v2, p1, :cond_1

    return v3

    :cond_1
    return v1

    :cond_2
    if-lez p1, :cond_3

    int-to-float p1, v0

    .line 2697
    iget v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mLastOffset:F

    mul-float/2addr p1, v0

    float-to-int p1, p1

    if-ge v2, p1, :cond_3

    return v3

    :cond_3
    return v1
.end method

.method protected checkLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Z
    .locals 1

    .line 3021
    instance-of v0, p1, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$LayoutParams;

    if-eqz v0, :cond_0

    invoke-super {p0, p1}, Landroid/view/ViewGroup;->checkLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public clearOnPageChangeListeners()V
    .locals 1

    .line 759
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mOnPageChangeListeners:Ljava/util/List;

    if-eqz v0, :cond_0

    .line 760
    invoke-interface {v0}, Ljava/util/List;->clear()V

    :cond_0
    return-void
.end method

.method public computeScroll()V
    .locals 4

    const/4 v0, 0x1

    .line 1792
    iput-boolean v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mIsScrollStarted:Z

    .line 1793
    iget-object v1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mScroller:Landroid/widget/Scroller;

    invoke-virtual {v1}, Landroid/widget/Scroller;->isFinished()Z

    move-result v1

    if-nez v1, :cond_2

    iget-object v1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mScroller:Landroid/widget/Scroller;

    invoke-virtual {v1}, Landroid/widget/Scroller;->computeScrollOffset()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 1794
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getScrollX()I

    move-result v0

    .line 1795
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getScrollY()I

    move-result v1

    .line 1796
    iget-object v2, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mScroller:Landroid/widget/Scroller;

    invoke-virtual {v2}, Landroid/widget/Scroller;->getCurrX()I

    move-result v2

    .line 1797
    iget-object v3, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mScroller:Landroid/widget/Scroller;

    invoke-virtual {v3}, Landroid/widget/Scroller;->getCurrY()I

    move-result v3

    if-ne v0, v2, :cond_0

    if-eq v1, v3, :cond_1

    .line 1800
    :cond_0
    invoke-virtual {p0, v2, v3}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->scrollTo(II)V

    .line 1801
    invoke-direct {p0, v2}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->pageScrolled(I)Z

    move-result v0

    if-nez v0, :cond_1

    .line 1802
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mScroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->abortAnimation()V

    const/4 v0, 0x0

    .line 1803
    invoke-virtual {p0, v0, v3}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->scrollTo(II)V

    .line 1808
    :cond_1
    invoke-static {p0}, Landroidx/core/view/ViewCompat;->postInvalidateOnAnimation(Landroid/view/View;)V

    return-void

    .line 1813
    :cond_2
    invoke-direct {p0, v0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->completeScroll(Z)V

    return-void
.end method

.method dataSetChanged()V
    .locals 10

    .line 1026
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mAdapter:Landroidx/viewpager/widget/PagerAdapter;

    invoke-virtual {v0}, Landroidx/viewpager/widget/PagerAdapter;->getCount()I

    move-result v0

    .line 1027
    iput v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mExpectedAdapterCount:I

    .line 1028
    iget-object v1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    iget v2, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mOffscreenPageLimit:I

    mul-int/lit8 v2, v2, 0x2

    const/4 v3, 0x1

    add-int/2addr v2, v3

    const/4 v4, 0x0

    if-ge v1, v2, :cond_0

    iget-object v1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mItems:Ljava/util/ArrayList;

    .line 1029
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v1, v0, :cond_0

    move v1, v3

    goto :goto_0

    :cond_0
    move v1, v4

    .line 1030
    :goto_0
    iget v2, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mCurItem:I

    move v5, v4

    move v6, v5

    .line 1033
    :goto_1
    iget-object v7, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v7

    if-ge v5, v7, :cond_7

    .line 1034
    iget-object v7, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v7, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;

    .line 1035
    iget-object v8, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mAdapter:Landroidx/viewpager/widget/PagerAdapter;

    iget-object v9, v7, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->object:Ljava/lang/Object;

    invoke-virtual {v8, v9}, Landroidx/viewpager/widget/PagerAdapter;->getItemPosition(Ljava/lang/Object;)I

    move-result v8

    const/4 v9, -0x1

    if-ne v8, v9, :cond_1

    goto :goto_3

    :cond_1
    const/4 v9, -0x2

    if-ne v8, v9, :cond_4

    .line 1042
    iget-object v1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    add-int/lit8 v5, v5, -0x1

    if-nez v6, :cond_2

    .line 1046
    iget-object v1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mAdapter:Landroidx/viewpager/widget/PagerAdapter;

    invoke-virtual {v1, p0}, Landroidx/viewpager/widget/PagerAdapter;->startUpdate(Landroid/view/ViewGroup;)V

    move v6, v3

    .line 1050
    :cond_2
    iget-object v1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mAdapter:Landroidx/viewpager/widget/PagerAdapter;

    iget v8, v7, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->position:I

    iget-object v9, v7, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->object:Ljava/lang/Object;

    invoke-virtual {v1, p0, v8, v9}, Landroidx/viewpager/widget/PagerAdapter;->destroyItem(Landroid/view/ViewGroup;ILjava/lang/Object;)V

    .line 1053
    iget v1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mCurItem:I

    iget v7, v7, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->position:I

    if-ne v1, v7, :cond_3

    .line 1055
    iget v1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mCurItem:I

    add-int/lit8 v2, v0, -0x1

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v4, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    move v2, v1

    :cond_3
    :goto_2
    move v1, v3

    goto :goto_3

    .line 1061
    :cond_4
    iget v9, v7, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->position:I

    if-eq v9, v8, :cond_6

    .line 1062
    iget v1, v7, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->position:I

    iget v9, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mCurItem:I

    if-ne v1, v9, :cond_5

    move v2, v8

    .line 1067
    :cond_5
    iput v8, v7, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->position:I

    goto :goto_2

    :cond_6
    :goto_3
    add-int/2addr v5, v3

    goto :goto_1

    :cond_7
    if-eqz v6, :cond_8

    .line 1073
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mAdapter:Landroidx/viewpager/widget/PagerAdapter;

    invoke-virtual {v0, p0}, Landroidx/viewpager/widget/PagerAdapter;->finishUpdate(Landroid/view/ViewGroup;)V

    .line 1076
    :cond_8
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mItems:Ljava/util/ArrayList;

    sget-object v5, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->COMPARATOR:Ljava/util/Comparator;

    invoke-static {v0, v5}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    if-eqz v1, :cond_b

    .line 1080
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getChildCount()I

    move-result v0

    move v1, v4

    :goto_4
    if-ge v1, v0, :cond_a

    .line 1082
    invoke-virtual {p0, v1}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    .line 1083
    invoke-virtual {v5}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    check-cast v5, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$LayoutParams;

    .line 1084
    iget-boolean v6, v5, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$LayoutParams;->isDecor:Z

    if-nez v6, :cond_9

    const/4 v6, 0x0

    .line 1085
    iput v6, v5, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$LayoutParams;->widthFactor:F

    :cond_9
    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    .line 1089
    :cond_a
    invoke-virtual {p0, v2, v4, v3}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->setCurrentItemInternal(IZZ)V

    .line 1090
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->requestLayout()V

    :cond_b
    return-void
.end method

.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 1

    .line 2740
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0, p1}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->executeKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    return p1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    return p1
.end method

.method public dispatchPopulateAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)Z
    .locals 6

    .line 2989
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityEvent;->getEventType()I

    move-result v0

    const/16 v1, 0x1000

    if-ne v0, v1, :cond_0

    .line 2990
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->dispatchPopulateAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)Z

    move-result p1

    return p1

    .line 2994
    :cond_0
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_2

    .line 2996
    invoke-virtual {p0, v2}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 2997
    invoke-virtual {v3}, Landroid/view/View;->getVisibility()I

    move-result v4

    if-nez v4, :cond_1

    .line 2998
    invoke-virtual {p0, v3}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->infoForChild(Landroid/view/View;)Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;

    move-result-object v4

    if-eqz v4, :cond_1

    .line 2999
    iget v4, v4, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->position:I

    iget v5, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mCurItem:I

    if-ne v4, v5, :cond_1

    .line 3000
    invoke-virtual {v3, p1}, Landroid/view/View;->dispatchPopulateAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)Z

    move-result v3

    if-eqz v3, :cond_1

    const/4 p1, 0x1

    return p1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return v1
.end method

.method distanceInfluenceForSnapDuration(F)F
    .locals 4

    const/high16 v0, 0x3f000000    # 0.5f

    sub-float/2addr p1, v0

    float-to-double v0, p1

    const-wide v2, 0x3fde28c7460698c7L    # 0.4712389167638204

    mul-double/2addr v0, v2

    double-to-float p1, v0

    float-to-double v0, p1

    .line 932
    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    double-to-float p1, v0

    return p1
.end method

.method public draw(Landroid/graphics/Canvas;)V
    .locals 7

    .line 2422
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->draw(Landroid/graphics/Canvas;)V

    .line 2425
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getOverScrollMode()I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    .line 2426
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mAdapter:Landroidx/viewpager/widget/PagerAdapter;

    if-eqz v0, :cond_0

    .line 2428
    invoke-virtual {v0}, Landroidx/viewpager/widget/PagerAdapter;->getCount()I

    move-result v0

    if-le v0, v2, :cond_0

    goto :goto_0

    .line 2452
    :cond_0
    iget-object p1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mLeftEdge:Landroidx/core/widget/EdgeEffectCompat;

    invoke-virtual {p1}, Landroidx/core/widget/EdgeEffectCompat;->finish()V

    .line 2453
    iget-object p1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mRightEdge:Landroidx/core/widget/EdgeEffectCompat;

    invoke-virtual {p1}, Landroidx/core/widget/EdgeEffectCompat;->finish()V

    goto/16 :goto_1

    .line 2429
    :cond_1
    :goto_0
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mLeftEdge:Landroidx/core/widget/EdgeEffectCompat;

    invoke-virtual {v0}, Landroidx/core/widget/EdgeEffectCompat;->isFinished()Z

    move-result v0

    if-nez v0, :cond_2

    .line 2430
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v0

    .line 2431
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getHeight()I

    move-result v1

    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getPaddingTop()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getPaddingBottom()I

    move-result v2

    sub-int/2addr v1, v2

    .line 2432
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getWidth()I

    move-result v2

    const/high16 v3, 0x43870000    # 270.0f

    .line 2434
    invoke-virtual {p1, v3}, Landroid/graphics/Canvas;->rotate(F)V

    neg-int v3, v1

    .line 2435
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getPaddingTop()I

    move-result v4

    add-int/2addr v3, v4

    int-to-float v3, v3

    iget v4, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mFirstOffset:F

    int-to-float v5, v2

    mul-float/2addr v4, v5

    invoke-virtual {p1, v3, v4}, Landroid/graphics/Canvas;->translate(FF)V

    .line 2436
    iget-object v3, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mLeftEdge:Landroidx/core/widget/EdgeEffectCompat;

    invoke-virtual {v3, v1, v2}, Landroidx/core/widget/EdgeEffectCompat;->setSize(II)V

    .line 2437
    iget-object v1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mLeftEdge:Landroidx/core/widget/EdgeEffectCompat;

    invoke-virtual {v1, p1}, Landroidx/core/widget/EdgeEffectCompat;->draw(Landroid/graphics/Canvas;)Z

    move-result v1

    .line 2438
    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 2440
    :cond_2
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mRightEdge:Landroidx/core/widget/EdgeEffectCompat;

    invoke-virtual {v0}, Landroidx/core/widget/EdgeEffectCompat;->isFinished()Z

    move-result v0

    if-nez v0, :cond_3

    .line 2441
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v0

    .line 2442
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getWidth()I

    move-result v2

    .line 2443
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getHeight()I

    move-result v3

    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getPaddingTop()I

    move-result v4

    sub-int/2addr v3, v4

    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getPaddingBottom()I

    move-result v4

    sub-int/2addr v3, v4

    const/high16 v4, 0x42b40000    # 90.0f

    .line 2445
    invoke-virtual {p1, v4}, Landroid/graphics/Canvas;->rotate(F)V

    .line 2446
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getPaddingTop()I

    move-result v4

    neg-int v4, v4

    int-to-float v4, v4

    iget v5, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mLastOffset:F

    const/high16 v6, 0x3f800000    # 1.0f

    add-float/2addr v5, v6

    neg-float v5, v5

    int-to-float v6, v2

    mul-float/2addr v5, v6

    invoke-virtual {p1, v4, v5}, Landroid/graphics/Canvas;->translate(FF)V

    .line 2447
    iget-object v4, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mRightEdge:Landroidx/core/widget/EdgeEffectCompat;

    invoke-virtual {v4, v3, v2}, Landroidx/core/widget/EdgeEffectCompat;->setSize(II)V

    .line 2448
    iget-object v2, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mRightEdge:Landroidx/core/widget/EdgeEffectCompat;

    invoke-virtual {v2, p1}, Landroidx/core/widget/EdgeEffectCompat;->draw(Landroid/graphics/Canvas;)Z

    move-result v2

    or-int/2addr v1, v2

    .line 2449
    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    :cond_3
    :goto_1
    if-eqz v1, :cond_4

    .line 2458
    invoke-static {p0}, Landroidx/core/view/ViewCompat;->postInvalidateOnAnimation(Landroid/view/View;)V

    :cond_4
    return-void
.end method

.method protected drawableStateChanged()V
    .locals 2

    .line 918
    invoke-super {p0}, Landroid/view/ViewGroup;->drawableStateChanged()V

    .line 919
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mMarginDrawable:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_0

    .line 920
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->isStateful()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 921
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getDrawableState()[I

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    :cond_0
    return-void
.end method

.method public endFakeDrag()V
    .locals 6

    .line 2550
    iget-boolean v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mFakeDragging:Z

    if-eqz v0, :cond_1

    .line 2554
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mAdapter:Landroidx/viewpager/widget/PagerAdapter;

    if-eqz v0, :cond_0

    .line 2555
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mVelocityTracker:Landroid/view/VelocityTracker;

    .line 2556
    iget v1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mMaximumVelocity:I

    int-to-float v1, v1

    const/16 v2, 0x3e8

    invoke-virtual {v0, v2, v1}, Landroid/view/VelocityTracker;->computeCurrentVelocity(IF)V

    .line 2557
    iget v1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mActivePointerId:I

    invoke-static {v0, v1}, Landroidx/core/view/VelocityTrackerCompat;->getXVelocity(Landroid/view/VelocityTracker;I)F

    move-result v0

    float-to-int v0, v0

    const/4 v1, 0x1

    .line 2559
    iput-boolean v1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mPopulatePending:Z

    .line 2560
    invoke-direct {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getClientWidth()I

    move-result v2

    .line 2561
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getScrollX()I

    move-result v3

    .line 2562
    invoke-direct {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->infoForCurrentScrollPosition()Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;

    move-result-object v4

    .line 2563
    iget v5, v4, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->position:I

    int-to-float v3, v3

    int-to-float v2, v2

    div-float/2addr v3, v2

    .line 2564
    iget v2, v4, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->offset:F

    sub-float/2addr v3, v2

    iget v2, v4, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->widthFactor:F

    div-float/2addr v3, v2

    .line 2565
    iget v2, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mLastMotionX:F

    iget v4, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mInitialMotionX:F

    sub-float/2addr v2, v4

    float-to-int v2, v2

    .line 2566
    invoke-direct {p0, v5, v3, v0, v2}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->determineTargetPage(IFII)I

    move-result v2

    .line 2568
    invoke-virtual {p0, v2, v1, v1, v0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->setCurrentItemInternal(IZZI)V

    .line 2570
    :cond_0
    invoke-direct {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->endDrag()V

    const/4 v0, 0x0

    .line 2572
    iput-boolean v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mFakeDragging:Z

    return-void

    .line 2551
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "No fake drag in progress. Call beginFakeDrag first."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public executeKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 2

    .line 2753
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_4

    .line 2754
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/16 v1, 0x15

    if-eq v0, v1, :cond_3

    const/16 v1, 0x16

    if-eq v0, v1, :cond_2

    const/16 v1, 0x3d

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 2765
    :cond_0
    invoke-virtual {p1}, Landroid/view/KeyEvent;->hasNoModifiers()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 p1, 0x2

    .line 2766
    invoke-virtual {p0, p1}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->arrowScroll(I)Z

    move-result p1

    return p1

    :cond_1
    const/4 v0, 0x1

    .line 2767
    invoke-virtual {p1, v0}, Landroid/view/KeyEvent;->hasModifiers(I)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 2768
    invoke-virtual {p0, v0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->arrowScroll(I)Z

    move-result p1

    return p1

    :cond_2
    const/16 p1, 0x42

    .line 2759
    invoke-virtual {p0, p1}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->arrowScroll(I)Z

    move-result p1

    return p1

    :cond_3
    const/16 p1, 0x11

    .line 2756
    invoke-virtual {p0, p1}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->arrowScroll(I)Z

    move-result p1

    return p1

    :cond_4
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method public fakeDragBy(F)V
    .locals 10

    .line 2583
    iget-boolean v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mFakeDragging:Z

    if-eqz v0, :cond_5

    .line 2587
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mAdapter:Landroidx/viewpager/widget/PagerAdapter;

    if-nez v0, :cond_0

    return-void

    .line 2591
    :cond_0
    iget v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mLastMotionX:F

    add-float/2addr v0, p1

    iput v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mLastMotionX:F

    .line 2593
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getScrollX()I

    move-result v0

    int-to-float v0, v0

    sub-float/2addr v0, p1

    .line 2595
    invoke-direct {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getClientWidth()I

    move-result p1

    int-to-float p1, p1

    .line 2597
    iget v1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mFirstOffset:F

    mul-float/2addr v1, p1

    .line 2598
    iget v2, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mLastOffset:F

    mul-float/2addr v2, p1

    .line 2600
    iget-object v3, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mItems:Ljava/util/ArrayList;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;

    .line 2601
    iget-object v4, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;

    .line 2602
    iget v5, v3, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->position:I

    if-eqz v5, :cond_1

    .line 2603
    iget v1, v3, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->offset:F

    mul-float/2addr v1, p1

    .line 2605
    :cond_1
    iget v3, v4, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->position:I

    iget-object v5, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mAdapter:Landroidx/viewpager/widget/PagerAdapter;

    invoke-virtual {v5}, Landroidx/viewpager/widget/PagerAdapter;->getCount()I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    if-eq v3, v5, :cond_2

    .line 2606
    iget v2, v4, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->offset:F

    mul-float/2addr v2, p1

    :cond_2
    cmpg-float p1, v0, v1

    if-gez p1, :cond_3

    move v0, v1

    goto :goto_0

    :cond_3
    cmpl-float p1, v0, v2

    if-lez p1, :cond_4

    move v0, v2

    .line 2615
    :cond_4
    :goto_0
    iget p1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mLastMotionX:F

    float-to-int v1, v0

    int-to-float v2, v1

    sub-float/2addr v0, v2

    add-float/2addr p1, v0

    iput p1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mLastMotionX:F

    .line 2616
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getScrollY()I

    move-result p1

    invoke-virtual {p0, v1, p1}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->scrollTo(II)V

    .line 2617
    invoke-direct {p0, v1}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->pageScrolled(I)Z

    .line 2620
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    .line 2621
    iget-wide v2, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mFakeDragBeginTime:J

    iget v7, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mLastMotionX:F

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v6, 0x2

    invoke-static/range {v2 .. v9}, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;

    move-result-object p1

    .line 2623
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mVelocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v0, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 2624
    invoke-virtual {p1}, Landroid/view/MotionEvent;->recycle()V

    return-void

    .line 2584
    :cond_5
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "No fake drag in progress. Call beginFakeDrag first."

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method protected generateDefaultLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    .locals 1

    .line 3011
    new-instance v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$LayoutParams;

    invoke-direct {v0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$LayoutParams;-><init>()V

    return-object v0
.end method

.method public generateLayoutParams(Landroid/util/AttributeSet;)Landroid/view/ViewGroup$LayoutParams;
    .locals 2

    .line 3026
    new-instance v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$LayoutParams;

    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$LayoutParams;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-object v0
.end method

.method protected generateLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Landroid/view/ViewGroup$LayoutParams;
    .locals 0

    .line 3016
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->generateDefaultLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    return-object p1
.end method

.method public getAdapter()Landroidx/viewpager/widget/PagerAdapter;
    .locals 1

    .line 586
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mAdapter:Landroidx/viewpager/widget/PagerAdapter;

    return-object v0
.end method

.method protected getChildDrawingOrder(II)I
    .locals 2

    .line 807
    iget v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mDrawingOrder:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    add-int/lit8 p1, p1, -0x1

    sub-int p2, p1, p2

    .line 808
    :cond_0
    iget-object p1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mDrawingOrderedChildren:Ljava/util/ArrayList;

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$LayoutParams;

    iget p1, p1, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$LayoutParams;->childIndex:I

    return p1
.end method

.method public getCurrentItem()I
    .locals 1

    .line 641
    iget v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mCurItem:I

    return v0
.end method

.method public getOffscreenPageLimit()I
    .locals 1

    .line 831
    iget v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mOffscreenPageLimit:I

    return v0
.end method

.method public getPageMargin()I
    .locals 1

    .line 887
    iget v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mPageMargin:I

    return v0
.end method

.method infoForAnyChild(Landroid/view/View;)Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;
    .locals 1

    .line 1522
    :goto_0
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eq v0, p0, :cond_2

    if-eqz v0, :cond_1

    .line 1523
    instance-of p1, v0, Landroid/view/View;

    if-nez p1, :cond_0

    goto :goto_1

    .line 1526
    :cond_0
    move-object p1, v0

    check-cast p1, Landroid/view/View;

    goto :goto_0

    :cond_1
    :goto_1
    const/4 p1, 0x0

    return-object p1

    .line 1528
    :cond_2
    invoke-virtual {p0, p1}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->infoForChild(Landroid/view/View;)Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;

    move-result-object p1

    return-object p1
.end method

.method infoForChild(Landroid/view/View;)Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;
    .locals 4

    const/4 v0, 0x0

    .line 1511
    :goto_0
    iget-object v1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 1512
    iget-object v1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;

    .line 1513
    iget-object v2, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mAdapter:Landroidx/viewpager/widget/PagerAdapter;

    iget-object v3, v1, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->object:Ljava/lang/Object;

    invoke-virtual {v2, p1, v3}, Landroidx/viewpager/widget/PagerAdapter;->isViewFromObject(Landroid/view/View;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    return-object v1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method infoForPosition(I)Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;
    .locals 3

    const/4 v0, 0x0

    .line 1532
    :goto_0
    iget-object v1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 1533
    iget-object v1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;

    .line 1534
    iget v2, v1, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->position:I

    if-ne v2, p1, :cond_0

    return-object v1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method initViewPager()V
    .locals 5

    const/4 v0, 0x0

    .line 414
    invoke-virtual {p0, v0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->setWillNotDraw(Z)V

    const/high16 v0, 0x40000

    .line 415
    invoke-virtual {p0, v0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->setDescendantFocusability(I)V

    const/4 v0, 0x1

    .line 416
    invoke-virtual {p0, v0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->setFocusable(Z)V

    .line 417
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 418
    new-instance v2, Landroid/widget/Scroller;

    sget-object v3, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->sInterpolator:Landroid/view/animation/Interpolator;

    invoke-direct {v2, v1, v3}, Landroid/widget/Scroller;-><init>(Landroid/content/Context;Landroid/view/animation/Interpolator;)V

    iput-object v2, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mScroller:Landroid/widget/Scroller;

    .line 419
    invoke-static {v1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v2

    .line 420
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->density:F

    .line 422
    invoke-virtual {v2}, Landroid/view/ViewConfiguration;->getScaledPagingTouchSlop()I

    move-result v4

    iput v4, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mTouchSlop:I

    const/high16 v4, 0x43c80000    # 400.0f

    mul-float/2addr v4, v3

    float-to-int v4, v4

    .line 423
    iput v4, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mMinimumVelocity:I

    .line 424
    invoke-virtual {v2}, Landroid/view/ViewConfiguration;->getScaledMaximumFlingVelocity()I

    move-result v2

    iput v2, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mMaximumVelocity:I

    .line 425
    new-instance v2, Landroidx/core/widget/EdgeEffectCompat;

    invoke-direct {v2, v1}, Landroidx/core/widget/EdgeEffectCompat;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mLeftEdge:Landroidx/core/widget/EdgeEffectCompat;

    .line 426
    new-instance v2, Landroidx/core/widget/EdgeEffectCompat;

    invoke-direct {v2, v1}, Landroidx/core/widget/EdgeEffectCompat;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mRightEdge:Landroidx/core/widget/EdgeEffectCompat;

    const/high16 v1, 0x41c80000    # 25.0f

    mul-float/2addr v1, v3

    float-to-int v1, v1

    .line 428
    iput v1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mFlingDistance:I

    const/high16 v1, 0x40000000    # 2.0f

    mul-float/2addr v1, v3

    float-to-int v1, v1

    .line 429
    iput v1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mCloseEnough:I

    const/high16 v1, 0x41800000    # 16.0f

    mul-float/2addr v3, v1

    float-to-int v1, v3

    .line 430
    iput v1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mDefaultGutterSize:I

    .line 432
    new-instance v1, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$MyAccessibilityDelegate;

    invoke-direct {v1, p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$MyAccessibilityDelegate;-><init>(Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;)V

    invoke-static {p0, v1}, Landroidx/core/view/ViewCompat;->setAccessibilityDelegate(Landroid/view/View;Landroidx/core/view/AccessibilityDelegateCompat;)V

    .line 434
    invoke-static {p0}, Landroidx/core/view/ViewCompat;->getImportantForAccessibility(Landroid/view/View;)I

    move-result v1

    if-nez v1, :cond_0

    .line 436
    invoke-static {p0, v0}, Landroidx/core/view/ViewCompat;->setImportantForAccessibility(Landroid/view/View;I)V

    .line 440
    :cond_0
    new-instance v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$4;

    invoke-direct {v0, p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$4;-><init>(Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;)V

    invoke-static {p0, v0}, Landroidx/core/view/ViewCompat;->setOnApplyWindowInsetsListener(Landroid/view/View;Landroidx/core/view/OnApplyWindowInsetsListener;)V

    return-void
.end method

.method public isFakeDragging()Z
    .locals 1

    .line 2637
    iget-boolean v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mFakeDragging:Z

    return v0
.end method

.method protected onAttachedToWindow()V
    .locals 1

    .line 1543
    invoke-super {p0}, Landroid/view/ViewGroup;->onAttachedToWindow()V

    const/4 v0, 0x1

    .line 1544
    iput-boolean v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mFirstLayout:Z

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .line 492
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mEndScrollRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 494
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mScroller:Landroid/widget/Scroller;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/widget/Scroller;->isFinished()Z

    move-result v0

    if-nez v0, :cond_0

    .line 495
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mScroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->abortAnimation()V

    .line 497
    :cond_0
    invoke-super {p0}, Landroid/view/ViewGroup;->onDetachedFromWindow()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 17

    move-object/from16 v0, p0

    .line 2464
    invoke-super/range {p0 .. p1}, Landroid/view/ViewGroup;->onDraw(Landroid/graphics/Canvas;)V

    .line 2467
    iget v1, v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mPageMargin:I

    if-lez v1, :cond_4

    iget-object v1, v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mMarginDrawable:Landroid/graphics/drawable/Drawable;

    if-eqz v1, :cond_4

    iget-object v1, v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lez v1, :cond_4

    iget-object v1, v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mAdapter:Landroidx/viewpager/widget/PagerAdapter;

    if-eqz v1, :cond_4

    .line 2468
    invoke-virtual {v0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getScrollX()I

    move-result v1

    .line 2469
    invoke-virtual {v0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getWidth()I

    move-result v2

    .line 2471
    iget v3, v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mPageMargin:I

    int-to-float v3, v3

    int-to-float v4, v2

    div-float/2addr v3, v4

    .line 2473
    iget-object v5, v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mItems:Ljava/util/ArrayList;

    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;

    .line 2474
    iget v7, v5, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->offset:F

    .line 2475
    iget-object v8, v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v8

    .line 2476
    iget v9, v5, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->position:I

    .line 2477
    iget-object v10, v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mItems:Ljava/util/ArrayList;

    add-int/lit8 v11, v8, -0x1

    invoke-virtual {v10, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;

    iget v10, v10, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->position:I

    :goto_0
    if-ge v9, v10, :cond_4

    .line 2479
    :goto_1
    iget v11, v5, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->position:I

    if-le v9, v11, :cond_0

    if-ge v6, v8, :cond_0

    .line 2480
    iget-object v5, v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mItems:Ljava/util/ArrayList;

    add-int/lit8 v6, v6, 0x1

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;

    goto :goto_1

    .line 2484
    :cond_0
    iget v11, v5, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->position:I

    if-ne v9, v11, :cond_1

    .line 2485
    iget v7, v5, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->offset:F

    iget v11, v5, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->widthFactor:F

    add-float/2addr v7, v11

    mul-float/2addr v7, v4

    .line 2486
    iget v11, v5, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->offset:F

    iget v12, v5, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->widthFactor:F

    add-float/2addr v11, v12

    add-float/2addr v11, v3

    goto :goto_2

    .line 2488
    :cond_1
    iget-object v11, v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mAdapter:Landroidx/viewpager/widget/PagerAdapter;

    invoke-virtual {v11, v9}, Landroidx/viewpager/widget/PagerAdapter;->getPageWidth(I)F

    move-result v11

    add-float v12, v7, v11

    mul-float/2addr v12, v4

    add-float/2addr v11, v3

    add-float/2addr v7, v11

    move v11, v7

    move v7, v12

    .line 2493
    :goto_2
    iget v12, v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mPageMargin:I

    int-to-float v12, v12

    add-float/2addr v12, v7

    int-to-float v13, v1

    cmpl-float v12, v12, v13

    if-lez v12, :cond_2

    .line 2494
    iget-object v12, v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mMarginDrawable:Landroid/graphics/drawable/Drawable;

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v13

    iget v14, v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mTopPageBounds:I

    iget v15, v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mPageMargin:I

    int-to-float v15, v15

    add-float/2addr v15, v7

    .line 2495
    invoke-static {v15}, Ljava/lang/Math;->round(F)I

    move-result v15

    move/from16 v16, v1

    iget v1, v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mBottomPageBounds:I

    .line 2494
    invoke-virtual {v12, v13, v14, v15, v1}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 2496
    iget-object v1, v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mMarginDrawable:Landroid/graphics/drawable/Drawable;

    move-object/from16 v12, p1

    invoke-virtual {v1, v12}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    goto :goto_3

    :cond_2
    move-object/from16 v12, p1

    move/from16 v16, v1

    :goto_3
    add-int v1, v16, v2

    int-to-float v1, v1

    cmpl-float v1, v7, v1

    if-lez v1, :cond_3

    goto :goto_4

    :cond_3
    add-int/lit8 v9, v9, 0x1

    move v7, v11

    move/from16 v1, v16

    goto :goto_0

    :cond_4
    :goto_4
    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 13

    .line 2030
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    and-int/lit16 v1, v1, 0xff

    const/4 v2, 0x3

    const/4 v6, 0x0

    if-eq v1, v2, :cond_e

    const/4 v7, 0x1

    if-ne v1, v7, :cond_0

    goto/16 :goto_3

    :cond_0
    if-eqz v1, :cond_2

    .line 2043
    iget-boolean v2, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mIsBeingDragged:Z

    if-eqz v2, :cond_1

    return v7

    .line 2047
    :cond_1
    iget-boolean v2, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mIsUnableToDrag:Z

    if-eqz v2, :cond_2

    return v6

    :cond_2
    const/4 v2, 0x2

    if-eqz v1, :cond_a

    if-eq v1, v2, :cond_4

    const/4 v2, 0x6

    if-eq v1, v2, :cond_3

    goto/16 :goto_2

    .line 2147
    :cond_3
    invoke-direct/range {p0 .. p1}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->onSecondaryPointerUp(Landroid/view/MotionEvent;)V

    goto/16 :goto_2

    .line 2064
    :cond_4
    iget v1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mActivePointerId:I

    const/4 v2, -0x1

    if-ne v1, v2, :cond_5

    goto/16 :goto_2

    .line 2070
    :cond_5
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v1

    .line 2071
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getX(I)F

    move-result v8

    .line 2072
    iget v2, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mLastMotionX:F

    sub-float v2, v8, v2

    .line 2073
    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v9

    .line 2074
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getY(I)F

    move-result v10

    .line 2075
    iget v1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mInitialMotionY:F

    sub-float v1, v10, v1

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v11

    const/4 v1, 0x0

    cmpl-float v12, v2, v1

    if-eqz v12, :cond_6

    .line 2078
    iget v1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mLastMotionX:F

    invoke-direct {p0, v1, v2}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->isGutterDrag(FF)Z

    move-result v1

    if-nez v1, :cond_6

    float-to-int v3, v2

    float-to-int v4, v8

    float-to-int v5, v10

    const/4 v2, 0x0

    move-object v1, p0

    move-object v0, p0

    .line 2079
    invoke-virtual/range {v0 .. v5}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->canScroll(Landroid/view/View;ZIII)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 2081
    iput v8, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mLastMotionX:F

    .line 2082
    iput v10, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mLastMotionY:F

    .line 2083
    iput-boolean v7, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mIsUnableToDrag:Z

    return v6

    .line 2086
    :cond_6
    iget v1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mTouchSlop:I

    int-to-float v2, v1

    cmpl-float v2, v9, v2

    if-lez v2, :cond_8

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float/2addr v9, v2

    cmpl-float v2, v9, v11

    if-lez v2, :cond_8

    .line 2088
    iput-boolean v7, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mIsBeingDragged:Z

    .line 2089
    invoke-direct {p0, v7}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->requestParentDisallowInterceptTouchEvent(Z)V

    .line 2090
    invoke-direct {p0, v7}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->setScrollState(I)V

    .line 2091
    iget v1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mInitialMotionX:F

    iget v2, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mTouchSlop:I

    int-to-float v2, v2

    if-lez v12, :cond_7

    add-float/2addr v1, v2

    goto :goto_0

    :cond_7
    sub-float/2addr v1, v2

    :goto_0
    iput v1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mLastMotionX:F

    .line 2093
    iput v10, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mLastMotionY:F

    .line 2094
    invoke-direct {p0, v7}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->setScrollingCacheEnabled(Z)V

    goto :goto_1

    :cond_8
    int-to-float v1, v1

    cmpl-float v1, v11, v1

    if-lez v1, :cond_9

    .line 2101
    iput-boolean v7, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mIsUnableToDrag:Z

    .line 2103
    :cond_9
    :goto_1
    iget-boolean v1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mIsBeingDragged:Z

    if-eqz v1, :cond_c

    .line 2105
    invoke-direct {p0, v8}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->performDrag(F)Z

    move-result v1

    if-eqz v1, :cond_c

    .line 2106
    invoke-static {p0}, Landroidx/core/view/ViewCompat;->postInvalidateOnAnimation(Landroid/view/View;)V

    goto :goto_2

    .line 2117
    :cond_a
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    iput v1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mInitialMotionX:F

    iput v1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mLastMotionX:F

    .line 2118
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    iput v1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mInitialMotionY:F

    iput v1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mLastMotionY:F

    .line 2119
    invoke-virtual {p1, v6}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v1

    iput v1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mActivePointerId:I

    .line 2120
    iput-boolean v6, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mIsUnableToDrag:Z

    .line 2122
    iput-boolean v7, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mIsScrollStarted:Z

    .line 2123
    iget-object v1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mScroller:Landroid/widget/Scroller;

    invoke-virtual {v1}, Landroid/widget/Scroller;->computeScrollOffset()Z

    .line 2124
    iget v1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mScrollState:I

    if-ne v1, v2, :cond_b

    iget-object v1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mScroller:Landroid/widget/Scroller;

    .line 2125
    invoke-virtual {v1}, Landroid/widget/Scroller;->getFinalX()I

    move-result v1

    iget-object v2, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mScroller:Landroid/widget/Scroller;

    invoke-virtual {v2}, Landroid/widget/Scroller;->getCurrX()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    iget v2, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mCloseEnough:I

    if-le v1, v2, :cond_b

    .line 2127
    iget-object v1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mScroller:Landroid/widget/Scroller;

    invoke-virtual {v1}, Landroid/widget/Scroller;->abortAnimation()V

    .line 2128
    iput-boolean v6, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mPopulatePending:Z

    .line 2129
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->populate()V

    .line 2130
    iput-boolean v7, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mIsBeingDragged:Z

    .line 2131
    invoke-direct {p0, v7}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->requestParentDisallowInterceptTouchEvent(Z)V

    .line 2132
    invoke-direct {p0, v7}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->setScrollState(I)V

    goto :goto_2

    .line 2134
    :cond_b
    invoke-direct {p0, v6}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->completeScroll(Z)V

    .line 2135
    iput-boolean v6, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mIsBeingDragged:Z

    .line 2151
    :cond_c
    :goto_2
    iget-object v1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mVelocityTracker:Landroid/view/VelocityTracker;

    if-nez v1, :cond_d

    .line 2152
    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v1

    iput-object v1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mVelocityTracker:Landroid/view/VelocityTracker;

    .line 2154
    :cond_d
    iget-object v1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mVelocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v1, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 2160
    iget-boolean v1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mIsBeingDragged:Z

    return v1

    .line 2036
    :cond_e
    :goto_3
    invoke-direct {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->resetTouch()Z

    return v6
.end method

.method protected onLayout(ZIIII)V
    .locals 18

    move-object/from16 v0, p0

    .line 1681
    invoke-virtual {v0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getChildCount()I

    move-result v1

    sub-int v2, p4, p2

    sub-int v3, p5, p3

    .line 1684
    invoke-virtual {v0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getPaddingLeft()I

    move-result v4

    .line 1685
    invoke-virtual {v0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getPaddingTop()I

    move-result v5

    .line 1686
    invoke-virtual {v0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getPaddingRight()I

    move-result v6

    .line 1687
    invoke-virtual {v0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getPaddingBottom()I

    move-result v7

    .line 1688
    invoke-virtual {v0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getScrollX()I

    move-result v8

    const/4 v10, 0x0

    const/4 v11, 0x0

    :goto_0
    const/16 v12, 0x8

    if-ge v10, v1, :cond_7

    .line 1695
    invoke-virtual {v0, v10}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getChildAt(I)Landroid/view/View;

    move-result-object v13

    .line 1696
    invoke-virtual {v13}, Landroid/view/View;->getVisibility()I

    move-result v14

    if-eq v14, v12, :cond_6

    .line 1697
    invoke-virtual {v13}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v12

    check-cast v12, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$LayoutParams;

    .line 1700
    iget-boolean v14, v12, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$LayoutParams;->isDecor:Z

    if-eqz v14, :cond_6

    .line 1701
    iget v14, v12, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$LayoutParams;->gravity:I

    and-int/lit8 v14, v14, 0x7

    .line 1702
    iget v12, v12, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$LayoutParams;->gravity:I

    and-int/lit8 v12, v12, 0x70

    const/4 v15, 0x1

    if-eq v14, v15, :cond_2

    const/4 v15, 0x3

    if-eq v14, v15, :cond_1

    const/4 v15, 0x5

    if-eq v14, v15, :cond_0

    move v14, v4

    goto :goto_2

    :cond_0
    sub-int v14, v2, v6

    .line 1716
    invoke-virtual {v13}, Landroid/view/View;->getMeasuredWidth()I

    move-result v15

    sub-int/2addr v14, v15

    .line 1717
    invoke-virtual {v13}, Landroid/view/View;->getMeasuredWidth()I

    move-result v15

    add-int/2addr v6, v15

    goto :goto_1

    .line 1709
    :cond_1
    invoke-virtual {v13}, Landroid/view/View;->getMeasuredWidth()I

    move-result v14

    add-int/2addr v14, v4

    goto :goto_2

    .line 1712
    :cond_2
    invoke-virtual {v13}, Landroid/view/View;->getMeasuredWidth()I

    move-result v14

    sub-int v14, v2, v14

    div-int/lit8 v14, v14, 0x2

    invoke-static {v14, v4}, Ljava/lang/Math;->max(II)I

    move-result v14

    :goto_1
    move/from16 v17, v14

    move v14, v4

    move/from16 v4, v17

    :goto_2
    const/16 v15, 0x10

    if-eq v12, v15, :cond_5

    const/16 v15, 0x30

    if-eq v12, v15, :cond_4

    const/16 v15, 0x50

    if-eq v12, v15, :cond_3

    move v12, v5

    goto :goto_4

    :cond_3
    sub-int v12, v3, v7

    .line 1733
    invoke-virtual {v13}, Landroid/view/View;->getMeasuredHeight()I

    move-result v15

    sub-int/2addr v12, v15

    .line 1734
    invoke-virtual {v13}, Landroid/view/View;->getMeasuredHeight()I

    move-result v15

    add-int/2addr v7, v15

    goto :goto_3

    .line 1726
    :cond_4
    invoke-virtual {v13}, Landroid/view/View;->getMeasuredHeight()I

    move-result v12

    add-int/2addr v12, v5

    goto :goto_4

    .line 1729
    :cond_5
    invoke-virtual {v13}, Landroid/view/View;->getMeasuredHeight()I

    move-result v12

    sub-int v12, v3, v12

    div-int/lit8 v12, v12, 0x2

    invoke-static {v12, v5}, Ljava/lang/Math;->max(II)I

    move-result v12

    :goto_3
    move/from16 v17, v12

    move v12, v5

    move/from16 v5, v17

    :goto_4
    add-int/2addr v4, v8

    .line 1739
    invoke-virtual {v13}, Landroid/view/View;->getMeasuredWidth()I

    move-result v15

    add-int/2addr v15, v4

    .line 1740
    invoke-virtual {v13}, Landroid/view/View;->getMeasuredHeight()I

    move-result v16

    add-int v9, v5, v16

    .line 1738
    invoke-virtual {v13, v4, v5, v15, v9}, Landroid/view/View;->layout(IIII)V

    add-int/lit8 v11, v11, 0x1

    move v5, v12

    move v4, v14

    :cond_6
    add-int/lit8 v10, v10, 0x1

    goto/16 :goto_0

    :cond_7
    sub-int/2addr v2, v4

    sub-int/2addr v2, v6

    const/4 v6, 0x0

    :goto_5
    if-ge v6, v1, :cond_a

    .line 1749
    invoke-virtual {v0, v6}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getChildAt(I)Landroid/view/View;

    move-result-object v8

    .line 1750
    invoke-virtual {v8}, Landroid/view/View;->getVisibility()I

    move-result v9

    if-eq v9, v12, :cond_9

    .line 1751
    invoke-virtual {v8}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    check-cast v9, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$LayoutParams;

    .line 1753
    iget-boolean v10, v9, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$LayoutParams;->isDecor:Z

    if-nez v10, :cond_9

    invoke-virtual {v0, v8}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->infoForChild(Landroid/view/View;)Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;

    move-result-object v10

    if-eqz v10, :cond_9

    int-to-float v13, v2

    .line 1754
    iget v10, v10, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->offset:F

    mul-float/2addr v10, v13

    float-to-int v10, v10

    add-int/2addr v10, v4

    .line 1757
    iget-boolean v14, v9, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$LayoutParams;->needsMeasure:Z

    if-eqz v14, :cond_8

    const/4 v14, 0x0

    .line 1760
    iput-boolean v14, v9, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$LayoutParams;->needsMeasure:Z

    .line 1761
    iget v9, v9, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$LayoutParams;->widthFactor:F

    mul-float/2addr v13, v9

    float-to-int v9, v13

    const/high16 v13, 0x40000000    # 2.0f

    invoke-static {v9, v13}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v9

    sub-int v14, v3, v5

    sub-int/2addr v14, v7

    .line 1764
    invoke-static {v14, v13}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v13

    .line 1767
    invoke-virtual {v8, v9, v13}, Landroid/view/View;->measure(II)V

    .line 1775
    :cond_8
    invoke-virtual {v8}, Landroid/view/View;->getMeasuredWidth()I

    move-result v9

    add-int/2addr v9, v10

    .line 1776
    invoke-virtual {v8}, Landroid/view/View;->getMeasuredHeight()I

    move-result v13

    add-int/2addr v13, v5

    .line 1774
    invoke-virtual {v8, v10, v5, v9, v13}, Landroid/view/View;->layout(IIII)V

    :cond_9
    add-int/lit8 v6, v6, 0x1

    goto :goto_5

    .line 1780
    :cond_a
    iput v5, v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mTopPageBounds:I

    sub-int/2addr v3, v7

    .line 1781
    iput v3, v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mBottomPageBounds:I

    .line 1782
    iput v11, v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mDecorChildCount:I

    .line 1784
    iget-boolean v1, v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mFirstLayout:Z

    if-eqz v1, :cond_b

    .line 1785
    iget v1, v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mCurItem:I

    const/4 v14, 0x0

    invoke-direct {v0, v1, v14, v14, v14}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->scrollToItem(IZIZ)V

    goto :goto_6

    :cond_b
    const/4 v14, 0x0

    .line 1787
    :goto_6
    iput-boolean v14, v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mFirstLayout:Z

    return-void
.end method

.method protected onMeasure(II)V
    .locals 16

    move-object/from16 v0, p0

    const/4 v1, 0x0

    move/from16 v2, p1

    .line 1554
    invoke-static {v1, v2}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getDefaultSize(II)I

    move-result v2

    move/from16 v3, p2

    .line 1555
    invoke-static {v1, v3}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getDefaultSize(II)I

    move-result v3

    .line 1554
    invoke-virtual {v0, v2, v3}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->setMeasuredDimension(II)V

    .line 1557
    invoke-virtual {v0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getMeasuredWidth()I

    move-result v2

    .line 1558
    div-int/lit8 v3, v2, 0xa

    .line 1559
    iget v4, v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mDefaultGutterSize:I

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    iput v3, v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mGutterSize:I

    .line 1562
    invoke-virtual {v0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getPaddingLeft()I

    move-result v3

    sub-int/2addr v2, v3

    invoke-virtual {v0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getPaddingRight()I

    move-result v3

    sub-int/2addr v2, v3

    .line 1563
    invoke-virtual {v0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getMeasuredHeight()I

    move-result v3

    invoke-virtual {v0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getPaddingTop()I

    move-result v4

    sub-int/2addr v3, v4

    invoke-virtual {v0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getPaddingBottom()I

    move-result v4

    sub-int/2addr v3, v4

    .line 1570
    invoke-virtual {v0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getChildCount()I

    move-result v4

    move v5, v1

    :goto_0
    const/16 v6, 0x8

    const/4 v7, 0x1

    const/high16 v8, 0x40000000    # 2.0f

    if-ge v5, v4, :cond_c

    .line 1572
    invoke-virtual {v0, v5}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getChildAt(I)Landroid/view/View;

    move-result-object v9

    .line 1573
    invoke-virtual {v9}, Landroid/view/View;->getVisibility()I

    move-result v10

    if-eq v10, v6, :cond_b

    .line 1574
    invoke-virtual {v9}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    check-cast v6, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$LayoutParams;

    if-eqz v6, :cond_b

    .line 1575
    iget-boolean v10, v6, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$LayoutParams;->isDecor:Z

    if-eqz v10, :cond_b

    .line 1576
    iget v10, v6, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$LayoutParams;->gravity:I

    and-int/lit8 v10, v10, 0x7

    .line 1577
    iget v11, v6, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$LayoutParams;->gravity:I

    and-int/lit8 v11, v11, 0x70

    const/16 v12, 0x30

    if-eq v11, v12, :cond_1

    const/16 v12, 0x50

    if-ne v11, v12, :cond_0

    goto :goto_1

    :cond_0
    move v11, v1

    goto :goto_2

    :cond_1
    :goto_1
    move v11, v7

    :goto_2
    const/4 v12, 0x3

    if-eq v10, v12, :cond_3

    const/4 v12, 0x5

    if-ne v10, v12, :cond_2

    goto :goto_3

    :cond_2
    move v7, v1

    :cond_3
    :goto_3
    const/high16 v10, -0x80000000

    if-eqz v11, :cond_4

    move v12, v10

    move v10, v8

    goto :goto_4

    :cond_4
    if-eqz v7, :cond_5

    move v12, v8

    goto :goto_4

    :cond_5
    move v12, v10

    .line 1591
    :goto_4
    iget v13, v6, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$LayoutParams;->width:I

    const/4 v14, -0x1

    const/4 v15, -0x2

    if-eq v13, v15, :cond_7

    .line 1593
    iget v10, v6, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$LayoutParams;->width:I

    if-eq v10, v14, :cond_6

    .line 1594
    iget v10, v6, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$LayoutParams;->width:I

    goto :goto_5

    :cond_6
    move v10, v2

    :goto_5
    move v13, v8

    goto :goto_6

    :cond_7
    move v13, v10

    move v10, v2

    .line 1597
    :goto_6
    iget v1, v6, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$LayoutParams;->height:I

    if-eq v1, v15, :cond_9

    .line 1599
    iget v1, v6, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$LayoutParams;->height:I

    if-eq v1, v14, :cond_8

    .line 1600
    iget v1, v6, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$LayoutParams;->height:I

    goto :goto_7

    :cond_8
    move v1, v3

    goto :goto_7

    :cond_9
    move v1, v3

    move v8, v12

    .line 1603
    :goto_7
    invoke-static {v10, v13}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v6

    .line 1604
    invoke-static {v1, v8}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v1

    .line 1605
    invoke-virtual {v9, v6, v1}, Landroid/view/View;->measure(II)V

    if-eqz v11, :cond_a

    .line 1608
    invoke-virtual {v9}, Landroid/view/View;->getMeasuredHeight()I

    move-result v1

    sub-int/2addr v3, v1

    goto :goto_8

    :cond_a
    if-eqz v7, :cond_b

    .line 1610
    invoke-virtual {v9}, Landroid/view/View;->getMeasuredWidth()I

    move-result v1

    sub-int/2addr v2, v1

    :cond_b
    :goto_8
    add-int/lit8 v5, v5, 0x1

    const/4 v1, 0x0

    goto/16 :goto_0

    .line 1616
    :cond_c
    invoke-static {v2, v8}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v1

    iput v1, v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mChildWidthMeasureSpec:I

    .line 1617
    invoke-static {v3, v8}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v1

    iput v1, v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mChildHeightMeasureSpec:I

    .line 1620
    iput-boolean v7, v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mInLayout:Z

    .line 1621
    invoke-virtual {v0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->populate()V

    const/4 v1, 0x0

    .line 1622
    iput-boolean v1, v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mInLayout:Z

    .line 1625
    invoke-virtual {v0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getChildCount()I

    move-result v3

    :goto_9
    if-ge v1, v3, :cond_f

    .line 1627
    invoke-virtual {v0, v1}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    .line 1628
    invoke-virtual {v4}, Landroid/view/View;->getVisibility()I

    move-result v5

    if-eq v5, v6, :cond_e

    .line 1633
    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    check-cast v5, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$LayoutParams;

    if-eqz v5, :cond_d

    .line 1634
    iget-boolean v7, v5, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$LayoutParams;->isDecor:Z

    if-nez v7, :cond_e

    :cond_d
    int-to-float v7, v2

    .line 1635
    iget v5, v5, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$LayoutParams;->widthFactor:F

    mul-float/2addr v7, v5

    float-to-int v5, v7

    invoke-static {v5, v8}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v5

    .line 1637
    iget v7, v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mChildHeightMeasureSpec:I

    invoke-virtual {v4, v5, v7}, Landroid/view/View;->measure(II)V

    :cond_e
    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    :cond_f
    return-void
.end method

.method protected onPageScrolled(IFI)V
    .locals 12

    .line 1864
    iget v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mDecorChildCount:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-lez v0, :cond_5

    .line 1865
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getScrollX()I

    move-result v0

    .line 1866
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getPaddingLeft()I

    move-result v3

    .line 1867
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getPaddingRight()I

    move-result v4

    .line 1868
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getWidth()I

    move-result v5

    .line 1869
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getChildCount()I

    move-result v6

    move v7, v1

    :goto_0
    if-ge v7, v6, :cond_5

    .line 1871
    invoke-virtual {p0, v7}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getChildAt(I)Landroid/view/View;

    move-result-object v8

    .line 1872
    invoke-virtual {v8}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    check-cast v9, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$LayoutParams;

    .line 1873
    iget-boolean v10, v9, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$LayoutParams;->isDecor:Z

    if-nez v10, :cond_0

    goto :goto_3

    .line 1875
    :cond_0
    iget v9, v9, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$LayoutParams;->gravity:I

    and-int/lit8 v9, v9, 0x7

    if-eq v9, v2, :cond_3

    const/4 v10, 0x3

    if-eq v9, v10, :cond_2

    const/4 v10, 0x5

    if-eq v9, v10, :cond_1

    move v9, v3

    goto :goto_2

    :cond_1
    sub-int v9, v5, v4

    .line 1890
    invoke-virtual {v8}, Landroid/view/View;->getMeasuredWidth()I

    move-result v10

    sub-int/2addr v9, v10

    .line 1891
    invoke-virtual {v8}, Landroid/view/View;->getMeasuredWidth()I

    move-result v10

    add-int/2addr v4, v10

    goto :goto_1

    .line 1883
    :cond_2
    invoke-virtual {v8}, Landroid/view/View;->getWidth()I

    move-result v9

    add-int/2addr v9, v3

    goto :goto_2

    .line 1886
    :cond_3
    invoke-virtual {v8}, Landroid/view/View;->getMeasuredWidth()I

    move-result v9

    sub-int v9, v5, v9

    div-int/lit8 v9, v9, 0x2

    invoke-static {v9, v3}, Ljava/lang/Math;->max(II)I

    move-result v9

    :goto_1
    move v11, v9

    move v9, v3

    move v3, v11

    :goto_2
    add-int/2addr v3, v0

    .line 1896
    invoke-virtual {v8}, Landroid/view/View;->getLeft()I

    move-result v10

    sub-int/2addr v3, v10

    if-eqz v3, :cond_4

    .line 1898
    invoke-virtual {v8, v3}, Landroid/view/View;->offsetLeftAndRight(I)V

    :cond_4
    move v3, v9

    :goto_3
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 1903
    :cond_5
    invoke-direct {p0, p1, p2, p3}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->dispatchOnPageScrolled(IFI)V

    .line 1905
    iget-object p1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mPageTransformer:Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$PageTransformer;

    if-eqz p1, :cond_7

    .line 1906
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getScrollX()I

    move-result p1

    .line 1907
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getChildCount()I

    move-result p2

    :goto_4
    if-ge v1, p2, :cond_7

    .line 1909
    invoke-virtual {p0, v1}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getChildAt(I)Landroid/view/View;

    move-result-object p3

    .line 1910
    invoke-virtual {p3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$LayoutParams;

    .line 1912
    iget-boolean v0, v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$LayoutParams;->isDecor:Z

    if-eqz v0, :cond_6

    goto :goto_5

    .line 1913
    :cond_6
    invoke-virtual {p3}, Landroid/view/View;->getLeft()I

    move-result v0

    sub-int/2addr v0, p1

    int-to-float v0, v0

    invoke-direct {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getClientWidth()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v0, v3

    .line 1914
    iget-object v3, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mPageTransformer:Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$PageTransformer;

    invoke-interface {v3, p3, v0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$PageTransformer;->transformPage(Landroid/view/View;F)V

    :goto_5
    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    .line 1918
    :cond_7
    iput-boolean v2, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mCalledSuper:Z

    return-void
.end method

.method protected onRequestFocusInDescendants(ILandroid/graphics/Rect;)Z
    .locals 8

    .line 2962
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getChildCount()I

    move-result v0

    and-int/lit8 v1, p1, 0x2

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_0

    move v1, v0

    move v0, v2

    move v4, v3

    goto :goto_0

    :cond_0
    add-int/lit8 v0, v0, -0x1

    const/4 v1, -0x1

    move v4, v1

    :goto_0
    if-eq v0, v1, :cond_2

    .line 2973
    invoke-virtual {p0, v0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    .line 2974
    invoke-virtual {v5}, Landroid/view/View;->getVisibility()I

    move-result v6

    if-nez v6, :cond_1

    .line 2975
    invoke-virtual {p0, v5}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->infoForChild(Landroid/view/View;)Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;

    move-result-object v6

    if-eqz v6, :cond_1

    .line 2976
    iget v6, v6, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->position:I

    iget v7, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mCurItem:I

    if-ne v6, v7, :cond_1

    .line 2977
    invoke-virtual {v5, p1, p2}, Landroid/view/View;->requestFocus(ILandroid/graphics/Rect;)Z

    move-result v5

    if-eqz v5, :cond_1

    return v3

    :cond_1
    add-int/2addr v0, v4

    goto :goto_0

    :cond_2
    return v2
.end method

.method public onRestoreInstanceState(Landroid/os/Parcelable;)V
    .locals 3

    .line 1451
    instance-of v0, p1, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$SavedState;

    if-nez v0, :cond_0

    .line 1452
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    return-void

    .line 1456
    :cond_0
    check-cast p1, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$SavedState;

    .line 1457
    invoke-virtual {p1}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$SavedState;->getSuperState()Landroid/os/Parcelable;

    move-result-object v0

    invoke-super {p0, v0}, Landroid/view/ViewGroup;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    .line 1459
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mAdapter:Landroidx/viewpager/widget/PagerAdapter;

    if-eqz v0, :cond_1

    .line 1460
    iget-object v1, p1, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$SavedState;->adapterState:Landroid/os/Parcelable;

    iget-object v2, p1, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$SavedState;->loader:Ljava/lang/ClassLoader;

    invoke-virtual {v0, v1, v2}, Landroidx/viewpager/widget/PagerAdapter;->restoreState(Landroid/os/Parcelable;Ljava/lang/ClassLoader;)V

    .line 1461
    iget p1, p1, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$SavedState;->position:I

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-virtual {p0, p1, v0, v1}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->setCurrentItemInternal(IZZ)V

    return-void

    .line 1463
    :cond_1
    iget v0, p1, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$SavedState;->position:I

    iput v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mRestoredCurItem:I

    .line 1464
    iget-object v0, p1, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$SavedState;->adapterState:Landroid/os/Parcelable;

    iput-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mRestoredAdapterState:Landroid/os/Parcelable;

    .line 1465
    iget-object p1, p1, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$SavedState;->loader:Ljava/lang/ClassLoader;

    iput-object p1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mRestoredClassLoader:Ljava/lang/ClassLoader;

    return-void
.end method

.method public onSaveInstanceState()Landroid/os/Parcelable;
    .locals 2

    .line 1440
    invoke-super {p0}, Landroid/view/ViewGroup;->onSaveInstanceState()Landroid/os/Parcelable;

    move-result-object v0

    .line 1441
    new-instance v1, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$SavedState;

    invoke-direct {v1, v0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$SavedState;-><init>(Landroid/os/Parcelable;)V

    .line 1442
    iget v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mCurItem:I

    iput v0, v1, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$SavedState;->position:I

    .line 1443
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mAdapter:Landroidx/viewpager/widget/PagerAdapter;

    if-eqz v0, :cond_0

    .line 1444
    invoke-virtual {v0}, Landroidx/viewpager/widget/PagerAdapter;->saveState()Landroid/os/Parcelable;

    move-result-object v0

    iput-object v0, v1, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$SavedState;->adapterState:Landroid/os/Parcelable;

    :cond_0
    return-object v1
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 1645
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/ViewGroup;->onSizeChanged(IIII)V

    if-eq p1, p3, :cond_0

    .line 1649
    iget p2, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mPageMargin:I

    invoke-direct {p0, p1, p3, p2, p2}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->recomputeScrollPosition(IIII)V

    :cond_0
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 7

    .line 2165
    iget-boolean v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mFakeDragging:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 2172
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v2, 0x0

    if-nez v0, :cond_1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getEdgeFlags()I

    move-result v0

    if-eqz v0, :cond_1

    return v2

    .line 2178
    :cond_1
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mAdapter:Landroidx/viewpager/widget/PagerAdapter;

    if-eqz v0, :cond_f

    invoke-virtual {v0}, Landroidx/viewpager/widget/PagerAdapter;->getCount()I

    move-result v0

    if-nez v0, :cond_2

    goto/16 :goto_2

    .line 2183
    :cond_2
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mVelocityTracker:Landroid/view/VelocityTracker;

    if-nez v0, :cond_3

    .line 2184
    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v0

    iput-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mVelocityTracker:Landroid/view/VelocityTracker;

    .line 2186
    :cond_3
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mVelocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v0, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 2188
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    and-int/lit16 v0, v0, 0xff

    if-eqz v0, :cond_c

    if-eq v0, v1, :cond_b

    const/4 v3, 0x2

    if-eq v0, v3, :cond_7

    const/4 v3, 0x3

    if-eq v0, v3, :cond_6

    const/4 v3, 0x5

    if-eq v0, v3, :cond_5

    const/4 v3, 0x6

    if-eq v0, v3, :cond_4

    goto/16 :goto_1

    .line 2282
    :cond_4
    invoke-direct {p0, p1}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->onSecondaryPointerUp(Landroid/view/MotionEvent;)V

    .line 2283
    iget v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mActivePointerId:I

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getX(I)F

    move-result p1

    iput p1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mLastMotionX:F

    goto/16 :goto_1

    .line 2275
    :cond_5
    invoke-static {p1}, Landroidx/core/view/MotionEventCompat;->getActionIndex(Landroid/view/MotionEvent;)I

    move-result v0

    .line 2276
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getX(I)F

    move-result v3

    .line 2277
    iput v3, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mLastMotionX:F

    .line 2278
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result p1

    iput p1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mActivePointerId:I

    goto/16 :goto_1

    .line 2269
    :cond_6
    iget-boolean p1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mIsBeingDragged:Z

    if-eqz p1, :cond_d

    .line 2270
    iget p1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mCurItem:I

    invoke-direct {p0, p1, v1, v2, v2}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->scrollToItem(IZIZ)V

    .line 2271
    invoke-direct {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->resetTouch()Z

    move-result v2

    goto/16 :goto_1

    .line 2204
    :cond_7
    iget-boolean v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mIsBeingDragged:Z

    if-nez v0, :cond_a

    .line 2205
    iget v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mActivePointerId:I

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v0

    const/4 v3, -0x1

    if-ne v0, v3, :cond_8

    .line 2209
    invoke-direct {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->resetTouch()Z

    move-result v2

    goto/16 :goto_1

    .line 2212
    :cond_8
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getX(I)F

    move-result v3

    .line 2213
    iget v4, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mLastMotionX:F

    sub-float v4, v3, v4

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    .line 2214
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getY(I)F

    move-result v0

    .line 2215
    iget v5, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mLastMotionY:F

    sub-float v5, v0, v5

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v5

    .line 2219
    iget v6, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mTouchSlop:I

    int-to-float v6, v6

    cmpl-float v6, v4, v6

    if-lez v6, :cond_a

    cmpl-float v4, v4, v5

    if-lez v4, :cond_a

    .line 2221
    iput-boolean v1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mIsBeingDragged:Z

    .line 2222
    invoke-direct {p0, v1}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->requestParentDisallowInterceptTouchEvent(Z)V

    .line 2223
    iget v4, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mInitialMotionX:F

    sub-float/2addr v3, v4

    const/4 v5, 0x0

    cmpl-float v3, v3, v5

    if-lez v3, :cond_9

    iget v3, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mTouchSlop:I

    int-to-float v3, v3

    add-float/2addr v4, v3

    goto :goto_0

    :cond_9
    iget v3, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mTouchSlop:I

    int-to-float v3, v3

    sub-float/2addr v4, v3

    :goto_0
    iput v4, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mLastMotionX:F

    .line 2225
    iput v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mLastMotionY:F

    .line 2226
    invoke-direct {p0, v1}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->setScrollState(I)V

    .line 2227
    invoke-direct {p0, v1}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->setScrollingCacheEnabled(Z)V

    .line 2230
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_a

    .line 2232
    invoke-interface {v0, v1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 2237
    :cond_a
    iget-boolean v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mIsBeingDragged:Z

    if-eqz v0, :cond_d

    .line 2239
    iget v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mActivePointerId:I

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v0

    .line 2240
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getX(I)F

    move-result p1

    .line 2241
    invoke-direct {p0, p1}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->performDrag(F)Z

    move-result v2

    goto :goto_1

    .line 2245
    :cond_b
    iget-boolean v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mIsBeingDragged:Z

    if-eqz v0, :cond_d

    .line 2246
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mVelocityTracker:Landroid/view/VelocityTracker;

    .line 2247
    iget v2, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mMaximumVelocity:I

    int-to-float v2, v2

    const/16 v3, 0x3e8

    invoke-virtual {v0, v3, v2}, Landroid/view/VelocityTracker;->computeCurrentVelocity(IF)V

    .line 2248
    iget v2, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mActivePointerId:I

    invoke-static {v0, v2}, Landroidx/core/view/VelocityTrackerCompat;->getXVelocity(Landroid/view/VelocityTracker;I)F

    move-result v0

    float-to-int v0, v0

    .line 2250
    iput-boolean v1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mPopulatePending:Z

    .line 2251
    invoke-direct {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getClientWidth()I

    move-result v2

    .line 2252
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getScrollX()I

    move-result v3

    .line 2253
    invoke-direct {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->infoForCurrentScrollPosition()Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;

    move-result-object v4

    .line 2254
    iget v5, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mPageMargin:I

    int-to-float v5, v5

    int-to-float v2, v2

    div-float/2addr v5, v2

    .line 2255
    iget v6, v4, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->position:I

    int-to-float v3, v3

    div-float/2addr v3, v2

    .line 2256
    iget v2, v4, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->offset:F

    sub-float/2addr v3, v2

    iget v2, v4, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->widthFactor:F

    add-float/2addr v2, v5

    div-float/2addr v3, v2

    .line 2258
    iget v2, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mActivePointerId:I

    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v2

    .line 2259
    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getX(I)F

    move-result p1

    .line 2260
    iget v2, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mInitialMotionX:F

    sub-float/2addr p1, v2

    float-to-int p1, p1

    .line 2261
    invoke-direct {p0, v6, v3, v0, p1}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->determineTargetPage(IFII)I

    move-result p1

    .line 2263
    invoke-virtual {p0, p1, v1, v1, v0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->setCurrentItemInternal(IZZI)V

    .line 2265
    invoke-direct {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->resetTouch()Z

    move-result v2

    goto :goto_1

    .line 2193
    :cond_c
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mScroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->abortAnimation()V

    .line 2194
    iput-boolean v2, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mPopulatePending:Z

    .line 2195
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->populate()V

    .line 2198
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mInitialMotionX:F

    iput v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mLastMotionX:F

    .line 2199
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mInitialMotionY:F

    iput v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mLastMotionY:F

    .line 2200
    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result p1

    iput p1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mActivePointerId:I

    :cond_d
    :goto_1
    if-eqz v2, :cond_e

    .line 2287
    invoke-static {p0}, Landroidx/core/view/ViewCompat;->postInvalidateOnAnimation(Landroid/view/View;)V

    :cond_e
    return v1

    :cond_f
    :goto_2
    return v2
.end method

.method pageLeft()Z
    .locals 2

    .line 2877
    iget v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mCurItem:I

    if-lez v0, :cond_0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    .line 2878
    invoke-virtual {p0, v0, v1}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->setCurrentItem(IZ)V

    return v1

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method pageRight()Z
    .locals 3

    .line 2885
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mAdapter:Landroidx/viewpager/widget/PagerAdapter;

    if-eqz v0, :cond_0

    iget v1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mCurItem:I

    invoke-virtual {v0}, Landroidx/viewpager/widget/PagerAdapter;->getCount()I

    move-result v0

    const/4 v2, 0x1

    sub-int/2addr v0, v2

    if-ge v1, v0, :cond_0

    .line 2886
    iget v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mCurItem:I

    add-int/2addr v0, v2

    invoke-virtual {p0, v0, v2}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->setCurrentItem(IZ)V

    return v2

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method populate()V
    .locals 1

    .line 1095
    iget v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mCurItem:I

    invoke-virtual {p0, v0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->populate(I)V

    return-void
.end method

.method populate(I)V
    .locals 17

    move-object/from16 v0, p0

    move/from16 v1, p1

    .line 1100
    iget v2, v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mCurItem:I

    if-eq v2, v1, :cond_0

    .line 1101
    invoke-virtual {v0, v2}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->infoForPosition(I)Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;

    move-result-object v2

    .line 1102
    iput v1, v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mCurItem:I

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    .line 1105
    :goto_0
    iget-object v1, v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mAdapter:Landroidx/viewpager/widget/PagerAdapter;

    if-nez v1, :cond_1

    .line 1106
    invoke-direct {v0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->sortChildDrawingOrder()V

    return-void

    .line 1114
    :cond_1
    iget-boolean v1, v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mPopulatePending:Z

    if-eqz v1, :cond_2

    .line 1116
    invoke-direct {v0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->sortChildDrawingOrder()V

    return-void

    .line 1123
    :cond_2
    invoke-virtual {v0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    if-nez v1, :cond_3

    goto/16 :goto_11

    .line 1127
    :cond_3
    iget-object v1, v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mAdapter:Landroidx/viewpager/widget/PagerAdapter;

    invoke-virtual {v1, v0}, Landroidx/viewpager/widget/PagerAdapter;->startUpdate(Landroid/view/ViewGroup;)V

    .line 1129
    iget v1, v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mOffscreenPageLimit:I

    .line 1130
    iget v4, v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mCurItem:I

    sub-int/2addr v4, v1

    const/4 v5, 0x0

    invoke-static {v5, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 1131
    iget-object v6, v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mAdapter:Landroidx/viewpager/widget/PagerAdapter;

    invoke-virtual {v6}, Landroidx/viewpager/widget/PagerAdapter;->getCount()I

    move-result v6

    add-int/lit8 v7, v6, -0x1

    .line 1132
    iget v8, v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mCurItem:I

    add-int/2addr v8, v1

    invoke-static {v7, v8}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 1134
    iget v7, v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mExpectedAdapterCount:I

    if-ne v6, v7, :cond_1f

    move v7, v5

    .line 1152
    :goto_1
    iget-object v8, v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v8

    if-ge v7, v8, :cond_5

    .line 1153
    iget-object v8, v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v8, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;

    .line 1154
    iget v9, v8, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->position:I

    iget v10, v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mCurItem:I

    if-lt v9, v10, :cond_4

    .line 1155
    iget v9, v8, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->position:I

    iget v10, v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mCurItem:I

    if-ne v9, v10, :cond_5

    goto :goto_2

    :cond_4
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    :cond_5
    const/4 v8, 0x0

    :goto_2
    if-nez v8, :cond_6

    if-lez v6, :cond_6

    .line 1161
    iget v8, v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mCurItem:I

    invoke-virtual {v0, v8, v7}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->addNewItem(II)Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;

    move-result-object v8

    :cond_6
    const/4 v9, 0x0

    if-eqz v8, :cond_17

    add-int/lit8 v10, v7, -0x1

    if-ltz v10, :cond_7

    .line 1170
    iget-object v11, v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v11, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;

    goto :goto_3

    :cond_7
    const/4 v11, 0x0

    .line 1171
    :goto_3
    invoke-direct {v0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getClientWidth()I

    move-result v12

    const/high16 v13, 0x40000000    # 2.0f

    if-gtz v12, :cond_8

    move v14, v9

    goto :goto_4

    .line 1172
    :cond_8
    iget v14, v8, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->widthFactor:F

    sub-float v14, v13, v14

    .line 1173
    invoke-virtual {v0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getPaddingLeft()I

    move-result v15

    int-to-float v15, v15

    int-to-float v3, v12

    div-float/2addr v15, v3

    add-float/2addr v14, v15

    .line 1174
    :goto_4
    iget v3, v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mCurItem:I

    add-int/lit8 v3, v3, -0x1

    move v15, v9

    :goto_5
    if-ltz v3, :cond_e

    cmpl-float v16, v15, v14

    if-ltz v16, :cond_a

    if-ge v3, v4, :cond_a

    if-nez v11, :cond_9

    goto :goto_7

    .line 1179
    :cond_9
    iget v5, v11, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->position:I

    if-ne v3, v5, :cond_d

    iget-boolean v5, v11, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->scrolling:Z

    if-nez v5, :cond_d

    .line 1180
    iget-object v5, v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v5, v10}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 1181
    iget-object v5, v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mAdapter:Landroidx/viewpager/widget/PagerAdapter;

    iget-object v11, v11, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->object:Ljava/lang/Object;

    invoke-virtual {v5, v0, v3, v11}, Landroidx/viewpager/widget/PagerAdapter;->destroyItem(Landroid/view/ViewGroup;ILjava/lang/Object;)V

    add-int/lit8 v10, v10, -0x1

    add-int/lit8 v7, v7, -0x1

    if-ltz v10, :cond_c

    .line 1188
    iget-object v5, v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v5, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;

    goto :goto_6

    :cond_a
    if-eqz v11, :cond_b

    .line 1190
    iget v5, v11, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->position:I

    if-ne v3, v5, :cond_b

    .line 1191
    iget v5, v11, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->widthFactor:F

    add-float/2addr v15, v5

    add-int/lit8 v10, v10, -0x1

    if-ltz v10, :cond_c

    .line 1193
    iget-object v5, v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v5, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;

    goto :goto_6

    :cond_b
    add-int/lit8 v5, v10, 0x1

    .line 1195
    invoke-virtual {v0, v3, v5}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->addNewItem(II)Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;

    move-result-object v5

    .line 1196
    iget v5, v5, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->widthFactor:F

    add-float/2addr v15, v5

    add-int/lit8 v7, v7, 0x1

    if-ltz v10, :cond_c

    .line 1198
    iget-object v5, v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v5, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;

    goto :goto_6

    :cond_c
    const/4 v5, 0x0

    :goto_6
    move-object v11, v5

    :cond_d
    add-int/lit8 v3, v3, -0x1

    const/4 v5, 0x0

    goto :goto_5

    .line 1202
    :cond_e
    :goto_7
    iget v3, v8, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->widthFactor:F

    add-int/lit8 v4, v7, 0x1

    cmpg-float v5, v3, v13

    if-gez v5, :cond_16

    .line 1205
    iget-object v5, v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v4, v5, :cond_f

    iget-object v5, v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;

    goto :goto_8

    :cond_f
    const/4 v5, 0x0

    :goto_8
    if-gtz v12, :cond_10

    move v10, v9

    goto :goto_9

    .line 1207
    :cond_10
    invoke-virtual {v0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getPaddingRight()I

    move-result v10

    int-to-float v10, v10

    int-to-float v11, v12

    div-float/2addr v10, v11

    add-float/2addr v10, v13

    .line 1208
    :goto_9
    iget v11, v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mCurItem:I

    :goto_a
    add-int/lit8 v11, v11, 0x1

    if-ge v11, v6, :cond_16

    cmpl-float v12, v3, v10

    if-ltz v12, :cond_13

    if-le v11, v1, :cond_13

    if-nez v5, :cond_11

    goto :goto_c

    .line 1213
    :cond_11
    iget v12, v5, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->position:I

    if-ne v11, v12, :cond_15

    iget-boolean v12, v5, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->scrolling:Z

    if-nez v12, :cond_15

    .line 1214
    iget-object v12, v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v12, v4}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 1215
    iget-object v12, v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mAdapter:Landroidx/viewpager/widget/PagerAdapter;

    iget-object v5, v5, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->object:Ljava/lang/Object;

    invoke-virtual {v12, v0, v11, v5}, Landroidx/viewpager/widget/PagerAdapter;->destroyItem(Landroid/view/ViewGroup;ILjava/lang/Object;)V

    .line 1220
    iget-object v5, v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v4, v5, :cond_12

    iget-object v5, v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;

    goto :goto_b

    :cond_12
    const/4 v5, 0x0

    goto :goto_b

    :cond_13
    if-eqz v5, :cond_14

    .line 1222
    iget v12, v5, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->position:I

    if-ne v11, v12, :cond_14

    .line 1223
    iget v5, v5, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->widthFactor:F

    add-float/2addr v3, v5

    add-int/lit8 v4, v4, 0x1

    .line 1225
    iget-object v5, v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v4, v5, :cond_12

    iget-object v5, v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;

    goto :goto_b

    .line 1227
    :cond_14
    invoke-virtual {v0, v11, v4}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->addNewItem(II)Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;

    move-result-object v5

    add-int/lit8 v4, v4, 0x1

    .line 1229
    iget v5, v5, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->widthFactor:F

    add-float/2addr v3, v5

    .line 1230
    iget-object v5, v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v4, v5, :cond_12

    iget-object v5, v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;

    :cond_15
    :goto_b
    goto :goto_a

    .line 1235
    :cond_16
    :goto_c
    invoke-direct {v0, v8, v7, v2}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->calculatePageOffsets(Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;ILio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;)V

    .line 1245
    :cond_17
    iget-object v1, v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mAdapter:Landroidx/viewpager/widget/PagerAdapter;

    iget v2, v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mCurItem:I

    if-eqz v8, :cond_18

    iget-object v3, v8, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->object:Ljava/lang/Object;

    goto :goto_d

    :cond_18
    const/4 v3, 0x0

    :goto_d
    invoke-virtual {v1, v0, v2, v3}, Landroidx/viewpager/widget/PagerAdapter;->setPrimaryItem(Landroid/view/ViewGroup;ILjava/lang/Object;)V

    .line 1247
    iget-object v1, v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mAdapter:Landroidx/viewpager/widget/PagerAdapter;

    invoke-virtual {v1, v0}, Landroidx/viewpager/widget/PagerAdapter;->finishUpdate(Landroid/view/ViewGroup;)V

    .line 1251
    invoke-virtual {v0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getChildCount()I

    move-result v1

    const/4 v2, 0x0

    :goto_e
    if-ge v2, v1, :cond_1a

    .line 1253
    invoke-virtual {v0, v2}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 1254
    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    check-cast v4, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$LayoutParams;

    .line 1255
    iput v2, v4, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$LayoutParams;->childIndex:I

    .line 1256
    iget-boolean v5, v4, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$LayoutParams;->isDecor:Z

    if-nez v5, :cond_19

    iget v5, v4, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$LayoutParams;->widthFactor:F

    cmpl-float v5, v5, v9

    if-nez v5, :cond_19

    .line 1258
    invoke-virtual {v0, v3}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->infoForChild(Landroid/view/View;)Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;

    move-result-object v3

    if-eqz v3, :cond_19

    .line 1260
    iget v5, v3, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->widthFactor:F

    iput v5, v4, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$LayoutParams;->widthFactor:F

    .line 1261
    iget v3, v3, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->position:I

    iput v3, v4, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$LayoutParams;->position:I

    :cond_19
    add-int/lit8 v2, v2, 0x1

    goto :goto_e

    .line 1265
    :cond_1a
    invoke-direct {v0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->sortChildDrawingOrder()V

    .line 1267
    invoke-virtual {v0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->hasFocus()Z

    move-result v1

    if-eqz v1, :cond_1e

    .line 1268
    invoke-virtual {v0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->findFocus()Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_1b

    .line 1269
    invoke-virtual {v0, v1}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->infoForAnyChild(Landroid/view/View;)Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;

    move-result-object v3

    goto :goto_f

    :cond_1b
    const/4 v3, 0x0

    :goto_f
    if-eqz v3, :cond_1c

    .line 1270
    iget v1, v3, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->position:I

    iget v2, v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mCurItem:I

    if-eq v1, v2, :cond_1e

    :cond_1c
    const/4 v5, 0x0

    .line 1271
    :goto_10
    invoke-virtual {v0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getChildCount()I

    move-result v1

    if-ge v5, v1, :cond_1e

    .line 1272
    invoke-virtual {v0, v5}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 1273
    invoke-virtual {v0, v1}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->infoForChild(Landroid/view/View;)Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;

    move-result-object v2

    if-eqz v2, :cond_1d

    .line 1274
    iget v2, v2, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->position:I

    iget v3, v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mCurItem:I

    if-ne v2, v3, :cond_1d

    const/4 v2, 0x2

    .line 1275
    invoke-virtual {v1, v2}, Landroid/view/View;->requestFocus(I)Z

    move-result v1

    if-eqz v1, :cond_1d

    goto :goto_11

    :cond_1d
    add-int/lit8 v5, v5, 0x1

    goto :goto_10

    :cond_1e
    :goto_11
    return-void

    .line 1137
    :cond_1f
    :try_start_0
    invoke-virtual {v0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getId()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_12

    .line 1139
    :catch_0
    invoke-virtual {v0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    .line 1141
    :goto_12
    new-instance v2, Ljava/lang/IllegalStateException;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "The application\'s PagerAdapter changed the adapter\'s contents without calling PagerAdapter#notifyDataSetChanged! Expected adapter item count: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v4, v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mExpectedAdapterCount:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", found: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " Pager id: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " Pager class: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 1145
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " Problematic adapter: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, v0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mAdapter:Landroidx/viewpager/widget/PagerAdapter;

    .line 1146
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method public removeOnAdapterChangeListener(Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$OnAdapterChangeListener;)V
    .locals 1

    .line 608
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mAdapterChangeListeners:Ljava/util/List;

    if-eqz v0, :cond_0

    .line 609
    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public removeOnPageChangeListener(Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$OnPageChangeListener;)V
    .locals 1

    .line 750
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mOnPageChangeListeners:Ljava/util/List;

    if-eqz v0, :cond_0

    .line 751
    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public removeView(Landroid/view/View;)V
    .locals 1

    .line 1503
    iget-boolean v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mInLayout:Z

    if-eqz v0, :cond_0

    .line 1504
    invoke-virtual {p0, p1}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->removeViewInLayout(Landroid/view/View;)V

    return-void

    .line 1506
    :cond_0
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    return-void
.end method

.method public setAdapter(Landroidx/viewpager/widget/PagerAdapter;)V
    .locals 7

    .line 519
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mAdapter:Landroidx/viewpager/widget/PagerAdapter;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 521
    iget-object v2, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mObserver:Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$PagerObserver;

    invoke-virtual {v0, v2}, Landroidx/viewpager/widget/PagerAdapter;->unregisterDataSetObserver(Landroid/database/DataSetObserver;)V

    .line 522
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mAdapter:Landroidx/viewpager/widget/PagerAdapter;

    invoke-virtual {v0, p0}, Landroidx/viewpager/widget/PagerAdapter;->startUpdate(Landroid/view/ViewGroup;)V

    move v0, v1

    .line 523
    :goto_0
    iget-object v2, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v0, v2, :cond_0

    .line 524
    iget-object v2, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;

    .line 525
    iget-object v3, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mAdapter:Landroidx/viewpager/widget/PagerAdapter;

    iget v4, v2, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->position:I

    iget-object v2, v2, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->object:Ljava/lang/Object;

    invoke-virtual {v3, p0, v4, v2}, Landroidx/viewpager/widget/PagerAdapter;->destroyItem(Landroid/view/ViewGroup;ILjava/lang/Object;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 527
    :cond_0
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mAdapter:Landroidx/viewpager/widget/PagerAdapter;

    invoke-virtual {v0, p0}, Landroidx/viewpager/widget/PagerAdapter;->finishUpdate(Landroid/view/ViewGroup;)V

    .line 528
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 529
    invoke-direct {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->removeNonDecorViews()V

    .line 530
    iput v1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mCurItem:I

    .line 531
    invoke-virtual {p0, v1, v1}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->scrollTo(II)V

    .line 534
    :cond_1
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mAdapter:Landroidx/viewpager/widget/PagerAdapter;

    .line 535
    iput-object p1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mAdapter:Landroidx/viewpager/widget/PagerAdapter;

    .line 536
    iput v1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mExpectedAdapterCount:I

    if-eqz p1, :cond_5

    .line 539
    iget-object v2, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mObserver:Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$PagerObserver;

    const/4 v3, 0x0

    if-nez v2, :cond_2

    .line 540
    new-instance v2, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$PagerObserver;

    invoke-direct {v2, p0, v3}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$PagerObserver;-><init>(Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$1;)V

    iput-object v2, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mObserver:Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$PagerObserver;

    .line 543
    :cond_2
    iget-object v2, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mAdapter:Landroidx/viewpager/widget/PagerAdapter;

    iget-object v4, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mObserver:Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$PagerObserver;

    invoke-virtual {v2, v4}, Landroidx/viewpager/widget/PagerAdapter;->registerDataSetObserver(Landroid/database/DataSetObserver;)V

    .line 544
    iput-boolean v1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mPopulatePending:Z

    .line 545
    iget-boolean v2, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mFirstLayout:Z

    const/4 v4, 0x1

    .line 546
    iput-boolean v4, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mFirstLayout:Z

    .line 547
    iget-object v5, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mAdapter:Landroidx/viewpager/widget/PagerAdapter;

    invoke-virtual {v5}, Landroidx/viewpager/widget/PagerAdapter;->getCount()I

    move-result v5

    iput v5, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mExpectedAdapterCount:I

    .line 548
    iget v5, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mRestoredCurItem:I

    if-ltz v5, :cond_3

    .line 549
    iget-object v2, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mAdapter:Landroidx/viewpager/widget/PagerAdapter;

    iget-object v5, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mRestoredAdapterState:Landroid/os/Parcelable;

    iget-object v6, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mRestoredClassLoader:Ljava/lang/ClassLoader;

    invoke-virtual {v2, v5, v6}, Landroidx/viewpager/widget/PagerAdapter;->restoreState(Landroid/os/Parcelable;Ljava/lang/ClassLoader;)V

    .line 550
    iget v2, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mRestoredCurItem:I

    invoke-virtual {p0, v2, v1, v4}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->setCurrentItemInternal(IZZ)V

    const/4 v2, -0x1

    .line 551
    iput v2, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mRestoredCurItem:I

    .line 552
    iput-object v3, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mRestoredAdapterState:Landroid/os/Parcelable;

    .line 553
    iput-object v3, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mRestoredClassLoader:Ljava/lang/ClassLoader;

    goto :goto_1

    :cond_3
    if-nez v2, :cond_4

    .line 555
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->populate()V

    goto :goto_1

    .line 557
    :cond_4
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->requestLayout()V

    .line 562
    :cond_5
    :goto_1
    iget-object v2, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mAdapterChangeListeners:Ljava/util/List;

    if-eqz v2, :cond_6

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_6

    .line 563
    iget-object v2, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mAdapterChangeListeners:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    :goto_2
    if-ge v1, v2, :cond_6

    .line 564
    iget-object v3, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mAdapterChangeListeners:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$OnAdapterChangeListener;

    invoke-interface {v3, p0, v0, p1}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$OnAdapterChangeListener;->onAdapterChanged(Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;Landroidx/viewpager/widget/PagerAdapter;Landroidx/viewpager/widget/PagerAdapter;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_6
    return-void
.end method

.method setChildrenDrawingOrderEnabledCompat(Z)V
    .locals 6

    .line 790
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mSetChildrenDrawingOrderEnabled:Ljava/lang/reflect/Method;

    const-string v1, "CustomViewPager"

    if-nez v0, :cond_0

    .line 792
    :try_start_0
    const-class v0, Landroid/view/ViewGroup;

    const-string v2, "setChildrenDrawingOrderEnabled"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Class;

    sget-object v4, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-virtual {v0, v2, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iput-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mSetChildrenDrawingOrderEnabled:Ljava/lang/reflect/Method;
    :try_end_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 795
    const-string v2, "Can\'t find setChildrenDrawingOrderEnabled"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 799
    :cond_0
    :goto_0
    :try_start_1
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mSetChildrenDrawingOrderEnabled:Ljava/lang/reflect/Method;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception p1

    .line 801
    const-string v0, "Error changing children drawing order"

    invoke-static {v1, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_1
    return-void
.end method

.method public setCurrentItem(I)V
    .locals 2

    const/4 v0, 0x0

    .line 625
    iput-boolean v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mPopulatePending:Z

    .line 626
    iget-boolean v1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mFirstLayout:Z

    xor-int/lit8 v1, v1, 0x1

    invoke-virtual {p0, p1, v1, v0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->setCurrentItemInternal(IZZ)V

    return-void
.end method

.method public setCurrentItem(IZ)V
    .locals 1

    const/4 v0, 0x0

    .line 636
    iput-boolean v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mPopulatePending:Z

    .line 637
    invoke-virtual {p0, p1, p2, v0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->setCurrentItemInternal(IZZ)V

    return-void
.end method

.method setCurrentItemInternal(IZZ)V
    .locals 1

    const/4 v0, 0x0

    .line 645
    invoke-virtual {p0, p1, p2, p3, v0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->setCurrentItemInternal(IZZI)V

    return-void
.end method

.method setCurrentItemInternal(IZZI)V
    .locals 4

    .line 649
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mAdapter:Landroidx/viewpager/widget/PagerAdapter;

    const/4 v1, 0x0

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Landroidx/viewpager/widget/PagerAdapter;->getCount()I

    move-result v0

    if-gtz v0, :cond_0

    goto :goto_2

    :cond_0
    if-nez p3, :cond_1

    .line 653
    iget p3, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mCurItem:I

    if-ne p3, p1, :cond_1

    iget-object p3, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mItems:Ljava/util/ArrayList;

    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    move-result p3

    if-eqz p3, :cond_1

    .line 654
    invoke-direct {p0, v1}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->setScrollingCacheEnabled(Z)V

    return-void

    :cond_1
    const/4 p3, 0x1

    if-gez p1, :cond_2

    move p1, v1

    goto :goto_0

    .line 660
    :cond_2
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mAdapter:Landroidx/viewpager/widget/PagerAdapter;

    invoke-virtual {v0}, Landroidx/viewpager/widget/PagerAdapter;->getCount()I

    move-result v0

    if-lt p1, v0, :cond_3

    .line 661
    iget-object p1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mAdapter:Landroidx/viewpager/widget/PagerAdapter;

    invoke-virtual {p1}, Landroidx/viewpager/widget/PagerAdapter;->getCount()I

    move-result p1

    sub-int/2addr p1, p3

    .line 663
    :cond_3
    :goto_0
    iget v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mOffscreenPageLimit:I

    .line 664
    iget v2, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mCurItem:I

    add-int v3, v2, v0

    if-gt p1, v3, :cond_4

    sub-int/2addr v2, v0

    if-ge p1, v2, :cond_5

    :cond_4
    move v0, v1

    .line 668
    :goto_1
    iget-object v2, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v0, v2, :cond_5

    .line 669
    iget-object v2, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;

    iput-boolean p3, v2, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->scrolling:Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 672
    :cond_5
    iget v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mCurItem:I

    if-eq v0, p1, :cond_6

    move v1, p3

    .line 674
    :cond_6
    iget-boolean p3, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mFirstLayout:Z

    if-eqz p3, :cond_8

    .line 677
    iput p1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mCurItem:I

    if-eqz v1, :cond_7

    .line 679
    invoke-direct {p0, p1}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->dispatchOnPageSelected(I)V

    .line 681
    :cond_7
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->requestLayout()V

    return-void

    .line 683
    :cond_8
    invoke-virtual {p0, p1}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->populate(I)V

    .line 684
    invoke-direct {p0, p1, p2, p4, v1}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->scrollToItem(IZIZ)V

    return-void

    .line 650
    :cond_9
    :goto_2
    invoke-direct {p0, v1}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->setScrollingCacheEnabled(Z)V

    return-void
.end method

.method setInternalPageChangeListener(Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$OnPageChangeListener;)Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$OnPageChangeListener;
    .locals 1

    .line 818
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mInternalPageChangeListener:Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$OnPageChangeListener;

    .line 819
    iput-object p1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mInternalPageChangeListener:Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$OnPageChangeListener;

    return-object v0
.end method

.method public setOffscreenPageLimit(I)V
    .locals 3

    const/4 v0, 0x1

    if-ge p1, v0, :cond_0

    .line 853
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Requested offscreen page limit "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " too small; defaulting to 1"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "CustomViewPager"

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    move p1, v0

    .line 857
    :cond_0
    iget v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mOffscreenPageLimit:I

    if-eq p1, v0, :cond_1

    .line 858
    iput p1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mOffscreenPageLimit:I

    .line 859
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->populate()V

    :cond_1
    return-void
.end method

.method public setOnPageChangeListener(Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$OnPageChangeListener;)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 723
    iput-object p1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mOnPageChangeListener:Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$OnPageChangeListener;

    return-void
.end method

.method public setPageMargin(I)V
    .locals 2

    .line 872
    iget v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mPageMargin:I

    .line 873
    iput p1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mPageMargin:I

    .line 875
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getWidth()I

    move-result v1

    .line 876
    invoke-direct {p0, v1, v1, p1, v0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->recomputeScrollPosition(IIII)V

    .line 878
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->requestLayout()V

    return-void
.end method

.method public setPageMarginDrawable(I)V
    .locals 1

    .line 908
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->setPageMarginDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public setPageMarginDrawable(Landroid/graphics/drawable/Drawable;)V
    .locals 0

    .line 896
    iput-object p1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mMarginDrawable:Landroid/graphics/drawable/Drawable;

    if-eqz p1, :cond_0

    .line 897
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->refreshDrawableState()V

    :cond_0
    if-nez p1, :cond_1

    const/4 p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    .line 898
    :goto_0
    invoke-virtual {p0, p1}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->setWillNotDraw(Z)V

    .line 899
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->invalidate()V

    return-void
.end method

.method public setPageTransformer(ZLio/github/dreierf/materialintroscreen/widgets/CustomViewPager$PageTransformer;)V
    .locals 4

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p2, :cond_0

    move v2, v0

    goto :goto_0

    :cond_0
    move v2, v1

    .line 778
    :goto_0
    iget-object v3, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mPageTransformer:Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$PageTransformer;

    if-eqz v3, :cond_1

    move v3, v0

    goto :goto_1

    :cond_1
    move v3, v1

    :goto_1
    if-eq v2, v3, :cond_2

    move v3, v0

    goto :goto_2

    :cond_2
    move v3, v1

    .line 779
    :goto_2
    iput-object p2, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mPageTransformer:Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$PageTransformer;

    .line 780
    invoke-virtual {p0, v2}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->setChildrenDrawingOrderEnabledCompat(Z)V

    if-eqz v2, :cond_4

    if-eqz p1, :cond_3

    const/4 v0, 0x2

    .line 782
    :cond_3
    iput v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mDrawingOrder:I

    goto :goto_3

    .line 784
    :cond_4
    iput v1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mDrawingOrder:I

    :goto_3
    if-eqz v3, :cond_5

    .line 786
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->populate()V

    :cond_5
    return-void
.end method

.method public smoothScrollTo(II)V
    .locals 1

    const/4 v0, 0x0

    .line 942
    invoke-virtual {p0, p1, p2, v0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->smoothScrollTo(III)V

    return-void
.end method

.method smoothScrollTo(III)V
    .locals 8

    .line 953
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 955
    invoke-direct {p0, v1}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->setScrollingCacheEnabled(Z)V

    return-void

    .line 960
    :cond_0
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mScroller:Landroid/widget/Scroller;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/widget/Scroller;->isFinished()Z

    move-result v0

    if-nez v0, :cond_2

    .line 966
    iget-boolean v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mIsScrollStarted:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mScroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->getCurrX()I

    move-result v0

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mScroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->getStartX()I

    move-result v0

    .line 968
    :goto_0
    iget-object v2, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mScroller:Landroid/widget/Scroller;

    invoke-virtual {v2}, Landroid/widget/Scroller;->abortAnimation()V

    .line 969
    invoke-direct {p0, v1}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->setScrollingCacheEnabled(Z)V

    goto :goto_1

    .line 971
    :cond_2
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getScrollX()I

    move-result v0

    :goto_1
    move v3, v0

    .line 973
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getScrollY()I

    move-result v4

    sub-int v5, p1, v3

    sub-int v6, p2, v4

    if-nez v5, :cond_3

    if-nez v6, :cond_3

    .line 977
    invoke-direct {p0, v1}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->completeScroll(Z)V

    .line 978
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->populate()V

    .line 979
    invoke-direct {p0, v1}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->setScrollState(I)V

    return-void

    :cond_3
    const/4 p1, 0x1

    .line 983
    invoke-direct {p0, p1}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->setScrollingCacheEnabled(Z)V

    const/4 p1, 0x2

    .line 984
    invoke-direct {p0, p1}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->setScrollState(I)V

    .line 986
    invoke-direct {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getClientWidth()I

    move-result p1

    .line 987
    div-int/lit8 p2, p1, 0x2

    .line 988
    invoke-static {v5}, Ljava/lang/Math;->abs(I)I

    move-result v0

    int-to-float v0, v0

    const/high16 v2, 0x3f800000    # 1.0f

    mul-float/2addr v0, v2

    int-to-float p1, p1

    div-float/2addr v0, p1

    invoke-static {v2, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    int-to-float p2, p2

    .line 990
    invoke-virtual {p0, v0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->distanceInfluenceForSnapDuration(F)F

    move-result v0

    mul-float/2addr v0, p2

    add-float/2addr p2, v0

    .line 993
    invoke-static {p3}, Ljava/lang/Math;->abs(I)I

    move-result p3

    if-lez p3, :cond_4

    int-to-float p1, p3

    div-float/2addr p2, p1

    .line 995
    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p1

    const/high16 p2, 0x447a0000    # 1000.0f

    mul-float/2addr p1, p2

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    mul-int/lit8 p1, p1, 0x4

    goto :goto_2

    .line 997
    :cond_4
    iget-object p2, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mAdapter:Landroidx/viewpager/widget/PagerAdapter;

    iget p3, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mCurItem:I

    invoke-virtual {p2, p3}, Landroidx/viewpager/widget/PagerAdapter;->getPageWidth(I)F

    move-result p2

    mul-float/2addr p1, p2

    .line 998
    invoke-static {v5}, Ljava/lang/Math;->abs(I)I

    move-result p2

    int-to-float p2, p2

    iget p3, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mPageMargin:I

    int-to-float p3, p3

    add-float/2addr p1, p3

    div-float/2addr p2, p1

    add-float/2addr p2, v2

    const/high16 p1, 0x42c80000    # 100.0f

    mul-float/2addr p2, p1

    float-to-int p1, p2

    :goto_2
    const/16 p2, 0x258

    .line 1001
    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result v7

    .line 1005
    iput-boolean v1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mIsScrollStarted:Z

    .line 1006
    iget-object v2, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mScroller:Landroid/widget/Scroller;

    invoke-virtual/range {v2 .. v7}, Landroid/widget/Scroller;->startScroll(IIIII)V

    .line 1007
    invoke-static {p0}, Landroidx/core/view/ViewCompat;->postInvalidateOnAnimation(Landroid/view/View;)V

    return-void
.end method

.method protected verifyDrawable(Landroid/graphics/drawable/Drawable;)Z
    .locals 1

    .line 913
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->verifyDrawable(Landroid/graphics/drawable/Drawable;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->mMarginDrawable:Landroid/graphics/drawable/Drawable;

    if-ne p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    return p1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    return p1
.end method
