.class public abstract Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;
.super Landroid/view/View;
.source "AbstractWheel.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel$SavedState;
    }
.end annotation


# static fields
.field private static final DEF_IS_CYCLIC:Z = false

.field private static final DEF_VISIBLE_ITEMS:I = 0x4

.field private static itemID:I = -0x1


# instance fields
.field private final LOG_TAG:Ljava/lang/String;

.field private changingListeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/tamsiree/rxui/view/wheelhorizontal/OnWheelChangedListener;",
            ">;"
        }
    .end annotation
.end field

.field private clickingListeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/tamsiree/rxui/view/wheelhorizontal/OnWheelClickedListener;",
            ">;"
        }
    .end annotation
.end field

.field protected mCurrentItemIdx:I

.field private mDataObserver:Landroid/database/DataSetObserver;

.field protected mFirstItemIdx:I

.field protected mIsAllVisible:Z

.field protected mIsCyclic:Z

.field protected mIsScrollingPerformed:Z

.field protected mItemsLayout:Landroid/widget/LinearLayout;

.field protected mLayoutHeight:I

.field protected mLayoutWidth:I

.field private mRecycler:Lcom/tamsiree/rxui/view/wheelhorizontal/WheelRecycler;

.field protected mScroller:Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;

.field protected mScrollingOffset:I

.field protected mViewAdapter:Lcom/tamsiree/rxui/view/wheelhorizontal/WheelViewAdapter;

.field protected mVisibleItems:I

.field private scrollingListeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/tamsiree/rxui/view/wheelhorizontal/OnWheelScrollListener;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 2

    .line 100
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 29
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-class v1, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;

    .line 30
    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " #"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v1, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->itemID:I

    add-int/lit8 v1, v1, 0x1

    sput v1, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->itemID:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->LOG_TAG:Ljava/lang/String;

    const/4 v0, 0x0

    .line 46
    iput v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mCurrentItemIdx:I

    .line 73
    new-instance v0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelRecycler;

    invoke-direct {v0, p0}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelRecycler;-><init>(Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;)V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mRecycler:Lcom/tamsiree/rxui/view/wheelhorizontal/WheelRecycler;

    .line 76
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->changingListeners:Ljava/util/List;

    .line 77
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->scrollingListeners:Ljava/util/List;

    .line 78
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->clickingListeners:Ljava/util/List;

    .line 101
    invoke-virtual {p0, p2, p3}, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->initAttributes(Landroid/util/AttributeSet;I)V

    .line 102
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->initData(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$000(Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;I)V
    .locals 0

    .line 25
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->doScroll(I)V

    return-void
.end method

.method private addItemView(IZ)Z
    .locals 1

    .line 827
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->getItemView(I)Landroid/view/View;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    if-eqz p2, :cond_0

    .line 830
    iget-object p2, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mItemsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p2, p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;I)V

    goto :goto_0

    .line 832
    :cond_0
    iget-object p2, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mItemsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :goto_0
    const/4 p1, 0x1

    return p1

    :cond_1
    return v0
.end method

.method private doScroll(I)V
    .locals 7

    .line 335
    iget v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mScrollingOffset:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mScrollingOffset:I

    .line 337
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->getItemDimension()I

    move-result p1

    .line 338
    iget v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mScrollingOffset:I

    div-int/2addr v0, p1

    .line 340
    iget v1, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mCurrentItemIdx:I

    sub-int/2addr v1, v0

    .line 341
    iget-object v2, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mViewAdapter:Lcom/tamsiree/rxui/view/wheelhorizontal/WheelViewAdapter;

    invoke-interface {v2}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelViewAdapter;->getItemsCount()I

    move-result v2

    .line 343
    iget v3, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mScrollingOffset:I

    rem-int/2addr v3, p1

    .line 344
    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v4

    div-int/lit8 v5, p1, 0x2

    const/4 v6, 0x0

    if-gt v4, v5, :cond_0

    move v3, v6

    .line 347
    :cond_0
    iget-boolean v4, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mIsCyclic:Z

    if-eqz v4, :cond_4

    if-lez v2, :cond_4

    if-lez v3, :cond_1

    add-int/lit8 v1, v1, -0x1

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    if-gez v3, :cond_2

    add-int/lit8 v1, v1, 0x1

    add-int/lit8 v0, v0, -0x1

    :cond_2
    :goto_0
    if-gez v1, :cond_3

    add-int/2addr v1, v2

    goto :goto_0

    .line 359
    :cond_3
    rem-int/2addr v1, v2

    goto :goto_1

    :cond_4
    if-gez v1, :cond_5

    .line 362
    iget v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mCurrentItemIdx:I

    move v1, v6

    goto :goto_1

    :cond_5
    if-lt v1, v2, :cond_6

    .line 365
    iget v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mCurrentItemIdx:I

    sub-int/2addr v0, v2

    add-int/lit8 v0, v0, 0x1

    add-int/lit8 v1, v2, -0x1

    goto :goto_1

    :cond_6
    if-lez v1, :cond_7

    if-lez v3, :cond_7

    add-int/lit8 v1, v1, -0x1

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_7
    add-int/lit8 v2, v2, -0x1

    if-ge v1, v2, :cond_8

    if-gez v3, :cond_8

    add-int/lit8 v1, v1, 0x1

    add-int/lit8 v0, v0, -0x1

    .line 376
    :cond_8
    :goto_1
    iget v2, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mScrollingOffset:I

    .line 377
    iget v3, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mCurrentItemIdx:I

    if-eq v1, v3, :cond_9

    .line 378
    invoke-virtual {p0, v1, v6}, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->setCurrentItem(IZ)V

    goto :goto_2

    .line 380
    :cond_9
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->invalidate()V

    .line 384
    :goto_2
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->getBaseDimension()I

    move-result v1

    mul-int/2addr v0, p1

    sub-int/2addr v2, v0

    .line 385
    iput v2, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mScrollingOffset:I

    if-le v2, v1, :cond_a

    .line 387
    rem-int/2addr v2, v1

    add-int/2addr v2, v1

    iput v2, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mScrollingOffset:I

    :cond_a
    return-void
.end method

.method private getItemView(I)Landroid/view/View;
    .locals 3

    .line 846
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mViewAdapter:Lcom/tamsiree/rxui/view/wheelhorizontal/WheelViewAdapter;

    if-eqz v0, :cond_3

    invoke-interface {v0}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelViewAdapter;->getItemsCount()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 849
    :cond_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mViewAdapter:Lcom/tamsiree/rxui/view/wheelhorizontal/WheelViewAdapter;

    invoke-interface {v0}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelViewAdapter;->getItemsCount()I

    move-result v0

    .line 850
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->isValidItemIndex(I)Z

    move-result v1

    if-nez v1, :cond_1

    .line 851
    iget-object p1, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mViewAdapter:Lcom/tamsiree/rxui/view/wheelhorizontal/WheelViewAdapter;

    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mRecycler:Lcom/tamsiree/rxui/view/wheelhorizontal/WheelRecycler;

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelRecycler;->getEmptyItem()Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mItemsLayout:Landroid/widget/LinearLayout;

    invoke-interface {p1, v0, v1}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelViewAdapter;->getEmptyItem(Landroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    return-object p1

    :cond_1
    :goto_0
    if-gez p1, :cond_2

    add-int/2addr p1, v0

    goto :goto_0

    .line 857
    :cond_2
    rem-int/2addr p1, v0

    .line 858
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mViewAdapter:Lcom/tamsiree/rxui/view/wheelhorizontal/WheelViewAdapter;

    iget-object v1, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mRecycler:Lcom/tamsiree/rxui/view/wheelhorizontal/WheelRecycler;

    invoke-virtual {v1}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelRecycler;->getItem()Landroid/view/View;

    move-result-object v1

    iget-object v2, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mItemsLayout:Landroid/widget/LinearLayout;

    invoke-interface {v0, p1, v1, v2}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelViewAdapter;->getItem(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    return-object p1

    :cond_3
    :goto_1
    const/4 p1, 0x0

    return-object p1
.end method

.method private getItemsRange()Lcom/tamsiree/rxui/view/wheelhorizontal/ItemsRange;
    .locals 5

    .line 776
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mIsAllVisible:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 777
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->getBaseDimension()I

    move-result v0

    .line 778
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->getItemDimension()I

    move-result v2

    if-eqz v2, :cond_0

    .line 780
    div-int/2addr v0, v2

    add-int/2addr v0, v1

    iput v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mVisibleItems:I

    .line 784
    :cond_0
    iget v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mCurrentItemIdx:I

    iget v2, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mVisibleItems:I

    div-int/lit8 v3, v2, 0x2

    sub-int/2addr v0, v3

    add-int v3, v0, v2

    .line 785
    rem-int/lit8 v2, v2, 0x2

    const/4 v4, 0x0

    if-nez v2, :cond_1

    move v2, v4

    goto :goto_0

    :cond_1
    move v2, v1

    :goto_0
    sub-int/2addr v3, v2

    .line 786
    iget v2, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mScrollingOffset:I

    if-eqz v2, :cond_3

    if-lez v2, :cond_2

    add-int/lit8 v0, v0, -0x1

    goto :goto_1

    :cond_2
    add-int/lit8 v3, v3, 0x1

    .line 793
    :cond_3
    :goto_1
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->isCyclic()Z

    move-result v2

    if-nez v2, :cond_6

    if-gez v0, :cond_4

    goto :goto_2

    :cond_4
    move v4, v0

    .line 797
    :goto_2
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mViewAdapter:Lcom/tamsiree/rxui/view/wheelhorizontal/WheelViewAdapter;

    invoke-interface {v0}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelViewAdapter;->getItemsCount()I

    move-result v0

    if-le v3, v0, :cond_5

    .line 798
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mViewAdapter:Lcom/tamsiree/rxui/view/wheelhorizontal/WheelViewAdapter;

    invoke-interface {v0}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelViewAdapter;->getItemsCount()I

    move-result v3

    :cond_5
    move v0, v4

    .line 801
    :cond_6
    new-instance v2, Lcom/tamsiree/rxui/view/wheelhorizontal/ItemsRange;

    sub-int/2addr v3, v0

    add-int/2addr v3, v1

    invoke-direct {v2, v0, v3}, Lcom/tamsiree/rxui/view/wheelhorizontal/ItemsRange;-><init>(II)V

    return-object v2
.end method


# virtual methods
.method public addChangingListener(Lcom/tamsiree/rxui/view/wheelhorizontal/OnWheelChangedListener;)V
    .locals 1

    .line 626
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->changingListeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public addClickingListener(Lcom/tamsiree/rxui/view/wheelhorizontal/OnWheelClickedListener;)V
    .locals 1

    .line 692
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->clickingListeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public addScrollingListener(Lcom/tamsiree/rxui/view/wheelhorizontal/OnWheelScrollListener;)V
    .locals 1

    .line 656
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->scrollingListeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method protected abstract createItemsLayout()V
.end method

.method protected abstract createScroller(Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller$ScrollingListener;)Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;
.end method

.method protected abstract doItemsLayout()V
.end method

.method protected abstract getBaseDimension()I
.end method

.method public getCurrentItem()I
    .locals 1

    .line 540
    iget v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mCurrentItemIdx:I

    return v0
.end method

.method protected abstract getItemDimension()I
.end method

.method protected abstract getMotionEventPosition(Landroid/view/MotionEvent;)F
.end method

.method public getViewAdapter()Lcom/tamsiree/rxui/view/wheelhorizontal/WheelViewAdapter;
    .locals 1

    .line 513
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mViewAdapter:Lcom/tamsiree/rxui/view/wheelhorizontal/WheelViewAdapter;

    return-object v0
.end method

.method public getVisibleItems()I
    .locals 1

    .line 483
    iget v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mVisibleItems:I

    return v0
.end method

.method protected initAttributes(Landroid/util/AttributeSet;I)V
    .locals 3

    .line 118
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->getContext()Landroid/content/Context;

    move-result-object v0

    sget-object v1, Lcom/tamsiree/rxui/R$styleable;->AbstractWheelView:[I

    const/4 v2, 0x0

    invoke-virtual {v0, p1, v1, p2, v2}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 119
    sget p2, Lcom/tamsiree/rxui/R$styleable;->AbstractWheelView_visibleItems:I

    const/4 v0, 0x4

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mVisibleItems:I

    .line 120
    sget p2, Lcom/tamsiree/rxui/R$styleable;->AbstractWheelView_isAllVisible:I

    invoke-virtual {p1, p2, v2}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    iput-boolean p2, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mIsAllVisible:Z

    .line 121
    sget p2, Lcom/tamsiree/rxui/R$styleable;->AbstractWheelView_isCyclic:I

    invoke-virtual {p1, p2, v2}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    iput-boolean p2, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mIsCyclic:Z

    .line 123
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method

.method protected initData(Landroid/content/Context;)V
    .locals 0

    .line 133
    new-instance p1, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel$1;

    invoke-direct {p1, p0}, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel$1;-><init>(Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;)V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mDataObserver:Landroid/database/DataSetObserver;

    .line 146
    new-instance p1, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel$2;

    invoke-direct {p1, p0}, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel$2;-><init>(Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;)V

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->createScroller(Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller$ScrollingListener;)Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;

    move-result-object p1

    iput-object p1, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mScroller:Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;

    return-void
.end method

.method public invalidateItemsLayout(Z)V
    .locals 3

    if-eqz p1, :cond_1

    .line 458
    iget-object p1, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mRecycler:Lcom/tamsiree/rxui/view/wheelhorizontal/WheelRecycler;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelRecycler;->clearAll()V

    .line 459
    iget-object p1, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mItemsLayout:Landroid/widget/LinearLayout;

    if-eqz p1, :cond_0

    .line 460
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    :cond_0
    const/4 p1, 0x0

    .line 462
    iput p1, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mScrollingOffset:I

    goto :goto_0

    .line 463
    :cond_1
    iget-object p1, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mItemsLayout:Landroid/widget/LinearLayout;

    if-eqz p1, :cond_2

    .line 465
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mRecycler:Lcom/tamsiree/rxui/view/wheelhorizontal/WheelRecycler;

    iget v1, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mFirstItemIdx:I

    new-instance v2, Lcom/tamsiree/rxui/view/wheelhorizontal/ItemsRange;

    invoke-direct {v2}, Lcom/tamsiree/rxui/view/wheelhorizontal/ItemsRange;-><init>()V

    invoke-virtual {v0, p1, v1, v2}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelRecycler;->recycleItems(Landroid/widget/LinearLayout;ILcom/tamsiree/rxui/view/wheelhorizontal/ItemsRange;)I

    .line 467
    :cond_2
    :goto_0
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->invalidate()V

    return-void
.end method

.method public isCyclic()Z
    .locals 1

    .line 600
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mIsCyclic:Z

    return v0
.end method

.method protected isValidItemIndex(I)Z
    .locals 1

    .line 811
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mViewAdapter:Lcom/tamsiree/rxui/view/wheelhorizontal/WheelViewAdapter;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelViewAdapter;->getItemsCount()I

    move-result v0

    if-lez v0, :cond_1

    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mIsCyclic:Z

    if-nez v0, :cond_0

    if-ltz p1, :cond_1

    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mViewAdapter:Lcom/tamsiree/rxui/view/wheelhorizontal/WheelViewAdapter;

    .line 812
    invoke-interface {v0}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelViewAdapter;->getItemsCount()I

    move-result v0

    if-ge p1, v0, :cond_1

    :cond_0
    const/4 p1, 0x1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method protected notifyChangingListeners(II)V
    .locals 2

    .line 645
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->changingListeners:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/tamsiree/rxui/view/wheelhorizontal/OnWheelChangedListener;

    .line 646
    invoke-interface {v1, p0, p1, p2}, Lcom/tamsiree/rxui/view/wheelhorizontal/OnWheelChangedListener;->onChanged(Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;II)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method protected notifyClickListenersAboutClick(I)V
    .locals 2

    .line 710
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->clickingListeners:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/tamsiree/rxui/view/wheelhorizontal/OnWheelClickedListener;

    .line 711
    invoke-interface {v1, p0, p1}, Lcom/tamsiree/rxui/view/wheelhorizontal/OnWheelClickedListener;->onItemClicked(Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;I)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method protected notifyScrollingListenersAboutEnd()V
    .locals 2

    .line 681
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->scrollingListeners:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/tamsiree/rxui/view/wheelhorizontal/OnWheelScrollListener;

    .line 682
    invoke-interface {v1, p0}, Lcom/tamsiree/rxui/view/wheelhorizontal/OnWheelScrollListener;->onScrollingFinished(Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method protected notifyScrollingListenersAboutStart()V
    .locals 2

    .line 672
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->scrollingListeners:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/tamsiree/rxui/view/wheelhorizontal/OnWheelScrollListener;

    .line 673
    invoke-interface {v1, p0}, Lcom/tamsiree/rxui/view/wheelhorizontal/OnWheelScrollListener;->onScrollingStarted(Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method protected onLayout(ZIIII)V
    .locals 0

    if-eqz p1, :cond_2

    sub-int/2addr p4, p2

    sub-int/2addr p5, p3

    .line 442
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->doItemsLayout()V

    .line 443
    iget p1, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mLayoutWidth:I

    if-ne p1, p4, :cond_0

    iget p1, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mLayoutHeight:I

    if-eq p1, p5, :cond_1

    .line 444
    :cond_0
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->getMeasuredWidth()I

    move-result p1

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->getMeasuredHeight()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->recreateAssets(II)V

    .line 446
    :cond_1
    iput p4, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mLayoutWidth:I

    .line 447
    iput p5, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mLayoutHeight:I

    :cond_2
    return-void
.end method

.method public onRestoreInstanceState(Landroid/os/Parcelable;)V
    .locals 2

    .line 218
    instance-of v0, p1, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel$SavedState;

    if-nez v0, :cond_0

    .line 219
    invoke-super {p0, p1}, Landroid/view/View;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    return-void

    .line 223
    :cond_0
    check-cast p1, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel$SavedState;

    .line 224
    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel$SavedState;->getSuperState()Landroid/os/Parcelable;

    move-result-object v0

    invoke-super {p0, v0}, Landroid/view/View;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    .line 227
    iget p1, p1, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel$SavedState;->currentItem:I

    iput p1, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mCurrentItemIdx:I

    .line 230
    new-instance p1, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel$3;

    invoke-direct {p1, p0}, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel$3;-><init>(Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;)V

    const-wide/16 v0, 0x64

    invoke-virtual {p0, p1, v0, v1}, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public onSaveInstanceState()Landroid/os/Parcelable;
    .locals 2

    .line 206
    invoke-super {p0}, Landroid/view/View;->onSaveInstanceState()Landroid/os/Parcelable;

    move-result-object v0

    .line 207
    new-instance v1, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel$SavedState;

    invoke-direct {v1, v0}, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel$SavedState;-><init>(Landroid/os/Parcelable;)V

    .line 210
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->getCurrentItem()I

    move-result v0

    iput v0, v1, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel$SavedState;->currentItem:I

    return-object v1
.end method

.method protected onScrollFinished()V
    .locals 0

    return-void
.end method

.method protected onScrollStarted()V
    .locals 0

    return-void
.end method

.method protected onScrollTouched()V
    .locals 0

    return-void
.end method

.method protected onScrollTouchedUp()V
    .locals 0

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 3

    .line 870
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->isEnabled()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_5

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->getViewAdapter()Lcom/tamsiree/rxui/view/wheelhorizontal/WheelViewAdapter;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_2

    .line 874
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-eqz v0, :cond_3

    const/4 v2, 0x2

    if-eq v0, v1, :cond_1

    if-eq v0, v2, :cond_3

    goto :goto_1

    .line 883
    :cond_1
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mIsScrollingPerformed:Z

    if-nez v0, :cond_4

    .line 884
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->getMotionEventPosition(Landroid/view/MotionEvent;)F

    move-result v0

    float-to-int v0, v0

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->getBaseDimension()I

    move-result v1

    div-int/2addr v1, v2

    sub-int/2addr v0, v1

    if-lez v0, :cond_2

    .line 886
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->getItemDimension()I

    move-result v1

    div-int/2addr v1, v2

    add-int/2addr v0, v1

    goto :goto_0

    .line 888
    :cond_2
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->getItemDimension()I

    move-result v1

    div-int/2addr v1, v2

    sub-int/2addr v0, v1

    .line 890
    :goto_0
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->getItemDimension()I

    move-result v1

    div-int/2addr v0, v1

    if-eqz v0, :cond_4

    .line 891
    iget v1, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mCurrentItemIdx:I

    add-int/2addr v1, v0

    invoke-virtual {p0, v1}, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->isValidItemIndex(I)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 892
    iget v1, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mCurrentItemIdx:I

    add-int/2addr v1, v0

    invoke-virtual {p0, v1}, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->notifyClickListenersAboutClick(I)V

    goto :goto_1

    .line 877
    :cond_3
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 878
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    invoke-interface {v0, v1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 899
    :cond_4
    :goto_1
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mScroller:Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;

    invoke-virtual {v0, p1}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    :cond_5
    :goto_2
    return v1
.end method

.method protected rebuildItems()Z
    .locals 6

    .line 729
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->getItemsRange()Lcom/tamsiree/rxui/view/wheelhorizontal/ItemsRange;

    move-result-object v0

    .line 731
    iget-object v1, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mItemsLayout:Landroid/widget/LinearLayout;

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_1

    .line 732
    iget-object v4, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mRecycler:Lcom/tamsiree/rxui/view/wheelhorizontal/WheelRecycler;

    iget v5, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mFirstItemIdx:I

    invoke-virtual {v4, v1, v5, v0}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelRecycler;->recycleItems(Landroid/widget/LinearLayout;ILcom/tamsiree/rxui/view/wheelhorizontal/ItemsRange;)I

    move-result v1

    .line 733
    iget v4, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mFirstItemIdx:I

    if-eq v4, v1, :cond_0

    move v4, v3

    goto :goto_0

    :cond_0
    move v4, v2

    .line 734
    :goto_0
    iput v1, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mFirstItemIdx:I

    goto :goto_1

    .line 736
    :cond_1
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->createItemsLayout()V

    move v4, v3

    :goto_1
    if-nez v4, :cond_4

    .line 741
    iget v1, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mFirstItemIdx:I

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/wheelhorizontal/ItemsRange;->getFirst()I

    move-result v4

    if-ne v1, v4, :cond_3

    iget-object v1, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mItemsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v1

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/wheelhorizontal/ItemsRange;->getCount()I

    move-result v4

    if-eq v1, v4, :cond_2

    goto :goto_2

    :cond_2
    move v4, v2

    goto :goto_3

    :cond_3
    :goto_2
    move v4, v3

    .line 744
    :cond_4
    :goto_3
    iget v1, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mFirstItemIdx:I

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/wheelhorizontal/ItemsRange;->getFirst()I

    move-result v5

    if-le v1, v5, :cond_6

    iget v1, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mFirstItemIdx:I

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/wheelhorizontal/ItemsRange;->getLast()I

    move-result v5

    if-gt v1, v5, :cond_6

    .line 745
    iget v1, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mFirstItemIdx:I

    sub-int/2addr v1, v3

    :goto_4
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/wheelhorizontal/ItemsRange;->getFirst()I

    move-result v5

    if-lt v1, v5, :cond_7

    .line 746
    invoke-direct {p0, v1, v3}, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->addItemView(IZ)Z

    move-result v5

    if-nez v5, :cond_5

    goto :goto_5

    .line 749
    :cond_5
    iput v1, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mFirstItemIdx:I

    add-int/lit8 v1, v1, -0x1

    goto :goto_4

    .line 752
    :cond_6
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/wheelhorizontal/ItemsRange;->getFirst()I

    move-result v1

    iput v1, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mFirstItemIdx:I

    .line 755
    :cond_7
    :goto_5
    iget v1, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mFirstItemIdx:I

    .line 756
    iget-object v3, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mItemsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v3

    :goto_6
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/wheelhorizontal/ItemsRange;->getCount()I

    move-result v5

    if-ge v3, v5, :cond_9

    .line 757
    iget v5, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mFirstItemIdx:I

    add-int/2addr v5, v3

    invoke-direct {p0, v5, v2}, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->addItemView(IZ)Z

    move-result v5

    if-nez v5, :cond_8

    iget-object v5, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mItemsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v5}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v5

    if-nez v5, :cond_8

    add-int/lit8 v1, v1, 0x1

    :cond_8
    add-int/lit8 v3, v3, 0x1

    goto :goto_6

    .line 761
    :cond_9
    iput v1, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mFirstItemIdx:I

    return v4
.end method

.method protected abstract recreateAssets(II)V
.end method

.method public removeChangingListener(Lcom/tamsiree/rxui/view/wheelhorizontal/OnWheelChangedListener;)V
    .locals 1

    .line 635
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->changingListeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public removeClickingListener(Lcom/tamsiree/rxui/view/wheelhorizontal/OnWheelClickedListener;)V
    .locals 1

    .line 701
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->clickingListeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public removeScrollingListener(Lcom/tamsiree/rxui/view/wheelhorizontal/OnWheelScrollListener;)V
    .locals 1

    .line 665
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->scrollingListeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public scroll(II)V
    .locals 1

    .line 324
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->getItemDimension()I

    move-result v0

    mul-int/2addr p1, v0

    iget v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mScrollingOffset:I

    sub-int/2addr p1, v0

    .line 325
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->onScrollTouched()V

    .line 326
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mScroller:Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;

    invoke-virtual {v0, p1, p2}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;->scroll(II)V

    return-void
.end method

.method public setAllItemsVisible(Z)V
    .locals 0

    .line 503
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mIsAllVisible:Z

    const/4 p1, 0x0

    .line 504
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->invalidateItemsLayout(Z)V

    return-void
.end method

.method public setCurrentItem(I)V
    .locals 1

    const/4 v0, 0x0

    .line 591
    invoke-virtual {p0, p1, v0}, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->setCurrentItem(IZ)V

    return-void
.end method

.method public setCurrentItem(IZ)V
    .locals 4

    .line 550
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mViewAdapter:Lcom/tamsiree/rxui/view/wheelhorizontal/WheelViewAdapter;

    if-eqz v0, :cond_7

    invoke-interface {v0}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelViewAdapter;->getItemsCount()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_2

    .line 554
    :cond_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mViewAdapter:Lcom/tamsiree/rxui/view/wheelhorizontal/WheelViewAdapter;

    invoke-interface {v0}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelViewAdapter;->getItemsCount()I

    move-result v0

    if-ltz p1, :cond_1

    if-lt p1, v0, :cond_3

    .line 556
    :cond_1
    iget-boolean v1, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mIsCyclic:Z

    if-eqz v1, :cond_7

    :goto_0
    if-gez p1, :cond_2

    add-int/2addr p1, v0

    goto :goto_0

    .line 560
    :cond_2
    rem-int/2addr p1, v0

    .line 565
    :cond_3
    iget v1, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mCurrentItemIdx:I

    if-eq p1, v1, :cond_7

    const/4 v2, 0x0

    if-eqz p2, :cond_6

    sub-int p2, p1, v1

    .line 568
    iget-boolean v3, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mIsCyclic:Z

    if-eqz v3, :cond_5

    .line 569
    invoke-static {p1, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    add-int/2addr v0, v1

    iget v1, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mCurrentItemIdx:I

    invoke-static {p1, v1}, Ljava/lang/Math;->max(II)I

    move-result p1

    sub-int/2addr v0, p1

    .line 570
    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    move-result p1

    if-ge v0, p1, :cond_5

    if-gez p2, :cond_4

    move p2, v0

    goto :goto_1

    :cond_4
    neg-int p1, v0

    move p2, p1

    .line 574
    :cond_5
    :goto_1
    invoke-virtual {p0, p2, v2}, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->scroll(II)V

    return-void

    .line 576
    :cond_6
    iput v2, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mScrollingOffset:I

    .line 578
    iput p1, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mCurrentItemIdx:I

    .line 579
    invoke-virtual {p0, v1, p1}, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->notifyChangingListeners(II)V

    .line 580
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->invalidate()V

    :cond_7
    :goto_2
    return-void
.end method

.method public setCyclic(Z)V
    .locals 0

    .line 609
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mIsCyclic:Z

    const/4 p1, 0x0

    .line 610
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->invalidateItemsLayout(Z)V

    return-void
.end method

.method public setInterpolator(Landroid/view/animation/Interpolator;)V
    .locals 1

    .line 314
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mScroller:Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;

    invoke-virtual {v0, p1}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;->setInterpolator(Landroid/view/animation/Interpolator;)V

    return-void
.end method

.method public setViewAdapter(Lcom/tamsiree/rxui/view/wheelhorizontal/WheelViewAdapter;)V
    .locals 2

    .line 524
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mViewAdapter:Lcom/tamsiree/rxui/view/wheelhorizontal/WheelViewAdapter;

    if-eqz v0, :cond_0

    .line 525
    iget-object v1, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mDataObserver:Landroid/database/DataSetObserver;

    invoke-interface {v0, v1}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelViewAdapter;->unregisterDataSetObserver(Landroid/database/DataSetObserver;)V

    .line 527
    :cond_0
    iput-object p1, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mViewAdapter:Lcom/tamsiree/rxui/view/wheelhorizontal/WheelViewAdapter;

    if-eqz p1, :cond_1

    .line 529
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mDataObserver:Landroid/database/DataSetObserver;

    invoke-interface {p1, v0}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelViewAdapter;->registerDataSetObserver(Landroid/database/DataSetObserver;)V

    :cond_1
    const/4 p1, 0x1

    .line 531
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->invalidateItemsLayout(Z)V

    return-void
.end method

.method public setVisibleItems(I)V
    .locals 0

    .line 494
    iput p1, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mVisibleItems:I

    return-void
.end method

.method public stopScrolling()V
    .locals 1

    .line 305
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mScroller:Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;->stopScrolling()V

    return-void
.end method
