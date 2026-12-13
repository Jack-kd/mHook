.class public Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;
.super Landroid/view/View;
.source "WheelView.java"


# static fields
.field private static final DEF_VISIBLE_ITEMS:I = 0x5

.field private static final ITEM_OFFSET_PERCENT:I = 0x0

.field private static final PADDING:I = 0xa


# instance fields
.field private SHADOWS_COLORS:[I

.field private bottomShadow:Landroid/graphics/drawable/GradientDrawable;

.field private centerDrawable:Landroid/graphics/drawable/Drawable;

.field private changingListeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/tamsiree/rxui/view/dialog/wheel/OnWheelChangedListener;",
            ">;"
        }
    .end annotation
.end field

.field private clickingListeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/tamsiree/rxui/view/dialog/wheel/OnWheelClickedListener;",
            ">;"
        }
    .end annotation
.end field

.field private currentItem:I

.field private dataObserver:Landroid/database/DataSetObserver;

.field private drawShadows:Z

.field private firstItem:I

.field isCyclic:Z

.field private isScrollingPerformed:Z

.field private itemHeight:I

.field private itemsLayout:Landroid/widget/LinearLayout;

.field private recycle:Lcom/tamsiree/rxui/view/dialog/wheel/WheelRecycle;

.field private scroller:Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller;

.field scrollingListener:Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller$ScrollingListener;

.field private scrollingListeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/tamsiree/rxui/view/dialog/wheel/OnWheelScrollListener;",
            ">;"
        }
    .end annotation
.end field

.field private scrollingOffset:I

.field private topShadow:Landroid/graphics/drawable/GradientDrawable;

.field private viewAdapter:Lcom/tamsiree/rxui/view/dialog/wheel/WheelViewAdapter;

.field private visibleItems:I

.field private wheelBackground:I

.field private wheelForeground:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 109
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const v0, -0xeeeeef

    const v1, 0xaaaaaa

    .line 29
    filled-new-array {v0, v1, v1}, [I

    move-result-object v0

    iput-object v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->SHADOWS_COLORS:[I

    const/4 v0, 0x0

    .line 42
    iput v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->currentItem:I

    const/4 v1, 0x5

    .line 45
    iput v1, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->visibleItems:I

    .line 48
    iput v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->itemHeight:I

    .line 54
    sget v1, Lcom/tamsiree/rxui/R$drawable;->wheel_bg:I

    iput v1, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->wheelBackground:I

    .line 55
    sget v1, Lcom/tamsiree/rxui/R$drawable;->wheel_val_holo:I

    iput v1, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->wheelForeground:I

    const/4 v1, 0x1

    .line 62
    iput-boolean v1, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->drawShadows:Z

    .line 70
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->isCyclic:Z

    .line 82
    new-instance v0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelRecycle;

    invoke-direct {v0, p0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelRecycle;-><init>(Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;)V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->recycle:Lcom/tamsiree/rxui/view/dialog/wheel/WheelRecycle;

    .line 85
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->changingListeners:Ljava/util/List;

    .line 86
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->scrollingListeners:Ljava/util/List;

    .line 87
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->clickingListeners:Ljava/util/List;

    .line 122
    new-instance v0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView$1;

    invoke-direct {v0, p0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView$1;-><init>(Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;)V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->scrollingListener:Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller$ScrollingListener;

    .line 199
    new-instance v0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView$2;

    invoke-direct {v0, p0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView$2;-><init>(Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;)V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->dataObserver:Landroid/database/DataSetObserver;

    .line 110
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->initData(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 101
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const p2, -0xeeeeef

    const v0, 0xaaaaaa

    .line 29
    filled-new-array {p2, v0, v0}, [I

    move-result-object p2

    iput-object p2, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->SHADOWS_COLORS:[I

    const/4 p2, 0x0

    .line 42
    iput p2, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->currentItem:I

    const/4 v0, 0x5

    .line 45
    iput v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->visibleItems:I

    .line 48
    iput p2, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->itemHeight:I

    .line 54
    sget v0, Lcom/tamsiree/rxui/R$drawable;->wheel_bg:I

    iput v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->wheelBackground:I

    .line 55
    sget v0, Lcom/tamsiree/rxui/R$drawable;->wheel_val_holo:I

    iput v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->wheelForeground:I

    const/4 v0, 0x1

    .line 62
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->drawShadows:Z

    .line 70
    iput-boolean p2, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->isCyclic:Z

    .line 82
    new-instance p2, Lcom/tamsiree/rxui/view/dialog/wheel/WheelRecycle;

    invoke-direct {p2, p0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelRecycle;-><init>(Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;)V

    iput-object p2, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->recycle:Lcom/tamsiree/rxui/view/dialog/wheel/WheelRecycle;

    .line 85
    new-instance p2, Ljava/util/LinkedList;

    invoke-direct {p2}, Ljava/util/LinkedList;-><init>()V

    iput-object p2, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->changingListeners:Ljava/util/List;

    .line 86
    new-instance p2, Ljava/util/LinkedList;

    invoke-direct {p2}, Ljava/util/LinkedList;-><init>()V

    iput-object p2, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->scrollingListeners:Ljava/util/List;

    .line 87
    new-instance p2, Ljava/util/LinkedList;

    invoke-direct {p2}, Ljava/util/LinkedList;-><init>()V

    iput-object p2, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->clickingListeners:Ljava/util/List;

    .line 122
    new-instance p2, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView$1;

    invoke-direct {p2, p0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView$1;-><init>(Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;)V

    iput-object p2, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->scrollingListener:Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller$ScrollingListener;

    .line 199
    new-instance p2, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView$2;

    invoke-direct {p2, p0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView$2;-><init>(Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;)V

    iput-object p2, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->dataObserver:Landroid/database/DataSetObserver;

    .line 102
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->initData(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 93
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const p2, -0xeeeeef

    const p3, 0xaaaaaa

    .line 29
    filled-new-array {p2, p3, p3}, [I

    move-result-object p2

    iput-object p2, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->SHADOWS_COLORS:[I

    const/4 p2, 0x0

    .line 42
    iput p2, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->currentItem:I

    const/4 p3, 0x5

    .line 45
    iput p3, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->visibleItems:I

    .line 48
    iput p2, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->itemHeight:I

    .line 54
    sget p3, Lcom/tamsiree/rxui/R$drawable;->wheel_bg:I

    iput p3, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->wheelBackground:I

    .line 55
    sget p3, Lcom/tamsiree/rxui/R$drawable;->wheel_val_holo:I

    iput p3, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->wheelForeground:I

    const/4 p3, 0x1

    .line 62
    iput-boolean p3, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->drawShadows:Z

    .line 70
    iput-boolean p2, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->isCyclic:Z

    .line 82
    new-instance p2, Lcom/tamsiree/rxui/view/dialog/wheel/WheelRecycle;

    invoke-direct {p2, p0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelRecycle;-><init>(Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;)V

    iput-object p2, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->recycle:Lcom/tamsiree/rxui/view/dialog/wheel/WheelRecycle;

    .line 85
    new-instance p2, Ljava/util/LinkedList;

    invoke-direct {p2}, Ljava/util/LinkedList;-><init>()V

    iput-object p2, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->changingListeners:Ljava/util/List;

    .line 86
    new-instance p2, Ljava/util/LinkedList;

    invoke-direct {p2}, Ljava/util/LinkedList;-><init>()V

    iput-object p2, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->scrollingListeners:Ljava/util/List;

    .line 87
    new-instance p2, Ljava/util/LinkedList;

    invoke-direct {p2}, Ljava/util/LinkedList;-><init>()V

    iput-object p2, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->clickingListeners:Ljava/util/List;

    .line 122
    new-instance p2, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView$1;

    invoke-direct {p2, p0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView$1;-><init>(Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;)V

    iput-object p2, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->scrollingListener:Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller$ScrollingListener;

    .line 199
    new-instance p2, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView$2;

    invoke-direct {p2, p0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView$2;-><init>(Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;)V

    iput-object p2, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->dataObserver:Landroid/database/DataSetObserver;

    .line 94
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->initData(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$000(Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;)Z
    .locals 0

    .line 26
    iget-boolean p0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->isScrollingPerformed:Z

    return p0
.end method

.method static synthetic access$002(Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;Z)Z
    .locals 0

    .line 26
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->isScrollingPerformed:Z

    return p1
.end method

.method static synthetic access$100(Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;I)V
    .locals 0

    .line 26
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->doScroll(I)V

    return-void
.end method

.method static synthetic access$200(Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;)I
    .locals 0

    .line 26
    iget p0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->scrollingOffset:I

    return p0
.end method

.method static synthetic access$202(Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;I)I
    .locals 0

    .line 26
    iput p1, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->scrollingOffset:I

    return p1
.end method

.method static synthetic access$300(Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;)Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller;
    .locals 0

    .line 26
    iget-object p0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->scroller:Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller;

    return-object p0
.end method

.method private addViewItem(IZ)Z
    .locals 1

    .line 869
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->getItemView(I)Landroid/view/View;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    if-eqz p2, :cond_0

    .line 872
    iget-object p2, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->itemsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p2, p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;I)V

    goto :goto_0

    .line 874
    :cond_0
    iget-object p2, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->itemsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :goto_0
    const/4 p1, 0x1

    return p1

    :cond_1
    return v0
.end method

.method private buildViewForMeasuring()V
    .locals 4

    .line 847
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->itemsLayout:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_0

    .line 848
    iget-object v1, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->recycle:Lcom/tamsiree/rxui/view/dialog/wheel/WheelRecycle;

    iget v2, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->firstItem:I

    new-instance v3, Lcom/tamsiree/rxui/view/dialog/wheel/ItemsRange;

    invoke-direct {v3}, Lcom/tamsiree/rxui/view/dialog/wheel/ItemsRange;-><init>()V

    invoke-virtual {v1, v0, v2, v3}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelRecycle;->recycleItems(Landroid/widget/LinearLayout;ILcom/tamsiree/rxui/view/dialog/wheel/ItemsRange;)I

    goto :goto_0

    .line 850
    :cond_0
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->createItemsLayout()V

    .line 855
    :goto_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->viewAdapter:Lcom/tamsiree/rxui/view/dialog/wheel/WheelViewAdapter;

    invoke-interface {v0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelViewAdapter;->getItemsCount()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    :goto_1
    if-ltz v0, :cond_2

    .line 856
    invoke-direct {p0, v0, v1}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->addViewItem(IZ)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 857
    iput v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->firstItem:I

    :cond_1
    add-int/lit8 v0, v0, -0x1

    goto :goto_1

    :cond_2
    return-void
.end method

.method private calculateLayoutWidth(II)I
    .locals 4

    .line 518
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->initResourcesIfNecessary()V

    .line 521
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->itemsLayout:Landroid/widget/LinearLayout;

    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v1, v2, v2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 522
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->itemsLayout:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-static {p1, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v2

    .line 523
    invoke-static {v1, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v3

    .line 522
    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->measure(II)V

    .line 524
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->itemsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getMeasuredWidth()I

    move-result v0

    const/high16 v2, 0x40000000    # 2.0f

    if-ne p2, v2, :cond_0

    goto :goto_0

    :cond_0
    add-int/lit8 v0, v0, 0x14

    .line 532
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->getSuggestedMinimumWidth()I

    move-result v3

    invoke-static {v0, v3}, Ljava/lang/Math;->max(II)I

    move-result v0

    const/high16 v3, -0x80000000

    if-ne p2, v3, :cond_1

    if-ge p1, v0, :cond_1

    goto :goto_0

    :cond_1
    move p1, v0

    .line 539
    :goto_0
    iget-object p2, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->itemsLayout:Landroid/widget/LinearLayout;

    add-int/lit8 v0, p1, -0x14

    invoke-static {v0, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v0

    .line 540
    invoke-static {v1, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v1

    .line 539
    invoke-virtual {p2, v0, v1}, Landroid/widget/LinearLayout;->measure(II)V

    return p1
.end method

.method private createItemsLayout()V
    .locals 2

    .line 836
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->itemsLayout:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    .line 837
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->itemsLayout:Landroid/widget/LinearLayout;

    const/4 v1, 0x1

    .line 838
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    :cond_0
    return-void
.end method

.method private doScroll(I)V
    .locals 7

    .line 678
    iget v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->scrollingOffset:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->scrollingOffset:I

    .line 680
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->getItemHeight()I

    move-result p1

    .line 681
    iget v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->scrollingOffset:I

    div-int/2addr v0, p1

    .line 683
    iget v1, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->currentItem:I

    sub-int/2addr v1, v0

    .line 684
    iget-object v2, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->viewAdapter:Lcom/tamsiree/rxui/view/dialog/wheel/WheelViewAdapter;

    invoke-interface {v2}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelViewAdapter;->getItemsCount()I

    move-result v2

    .line 686
    iget v3, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->scrollingOffset:I

    rem-int/2addr v3, p1

    .line 687
    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v4

    div-int/lit8 v5, p1, 0x2

    const/4 v6, 0x0

    if-gt v4, v5, :cond_0

    move v3, v6

    .line 690
    :cond_0
    iget-boolean v4, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->isCyclic:Z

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

    .line 702
    :cond_3
    rem-int/2addr v1, v2

    goto :goto_1

    :cond_4
    if-gez v1, :cond_5

    .line 706
    iget v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->currentItem:I

    move v1, v6

    goto :goto_1

    :cond_5
    if-lt v1, v2, :cond_6

    .line 709
    iget v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->currentItem:I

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

    .line 720
    :cond_8
    :goto_1
    iget v2, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->scrollingOffset:I

    .line 721
    iget v3, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->currentItem:I

    if-eq v1, v3, :cond_9

    .line 722
    invoke-virtual {p0, v1, v6}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->setCurrentItem(IZ)V

    goto :goto_2

    .line 724
    :cond_9
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->invalidate()V

    :goto_2
    mul-int/2addr v0, p1

    sub-int/2addr v2, v0

    .line 728
    iput v2, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->scrollingOffset:I

    .line 729
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->getHeight()I

    move-result p1

    if-le v2, p1, :cond_b

    .line 730
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->getHeight()I

    move-result p1

    if-gtz p1, :cond_a

    .line 731
    iput v6, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->scrollingOffset:I

    return-void

    .line 733
    :cond_a
    iget p1, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->scrollingOffset:I

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->getHeight()I

    move-result v0

    rem-int/2addr p1, v0

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->getHeight()I

    move-result v0

    add-int/2addr p1, v0

    iput p1, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->scrollingOffset:I

    :cond_b
    return-void
.end method

.method private drawCenterRect(Landroid/graphics/Canvas;)V
    .locals 5

    .line 635
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->getHeight()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    .line 636
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->getItemHeight()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    int-to-double v1, v1

    const-wide v3, 0x3ff3333333333333L    # 1.2

    mul-double/2addr v1, v3

    double-to-int v1, v1

    .line 637
    iget-object v2, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->centerDrawable:Landroid/graphics/drawable/Drawable;

    sub-int v3, v0, v1

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->getWidth()I

    move-result v4

    add-int/2addr v0, v1

    const/4 v1, 0x0

    invoke-virtual {v2, v1, v3, v4, v0}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 638
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->centerDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method private drawItems(Landroid/graphics/Canvas;)V
    .locals 3

    .line 620
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 622
    iget v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->currentItem:I

    iget v1, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->firstItem:I

    sub-int/2addr v0, v1

    invoke-direct {p0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->getItemHeight()I

    move-result v1

    mul-int/2addr v0, v1

    invoke-direct {p0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->getItemHeight()I

    move-result v1

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->getHeight()I

    move-result v2

    sub-int/2addr v1, v2

    div-int/lit8 v1, v1, 0x2

    add-int/2addr v0, v1

    neg-int v0, v0

    .line 623
    iget v1, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->scrollingOffset:I

    add-int/2addr v0, v1

    int-to-float v0, v0

    const/high16 v1, 0x41200000    # 10.0f

    invoke-virtual {p1, v1, v0}, Landroid/graphics/Canvas;->translate(FF)V

    .line 625
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->itemsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->draw(Landroid/graphics/Canvas;)V

    .line 627
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method private drawShadows(Landroid/graphics/Canvas;)V
    .locals 5

    .line 607
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->getItemHeight()I

    move-result v0

    int-to-double v0, v0

    const-wide/high16 v2, 0x3ff8000000000000L    # 1.5

    mul-double/2addr v0, v2

    double-to-int v0, v0

    .line 608
    iget-object v1, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->topShadow:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->getWidth()I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v3, v2, v0}, Landroid/graphics/drawable/GradientDrawable;->setBounds(IIII)V

    .line 609
    iget-object v1, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->topShadow:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v1, p1}, Landroid/graphics/drawable/GradientDrawable;->draw(Landroid/graphics/Canvas;)V

    .line 611
    iget-object v1, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->bottomShadow:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->getHeight()I

    move-result v2

    sub-int/2addr v2, v0

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->getHeight()I

    move-result v4

    invoke-virtual {v1, v3, v2, v0, v4}, Landroid/graphics/drawable/GradientDrawable;->setBounds(IIII)V

    .line 612
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->bottomShadow:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->draw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method private getDesiredHeight(Landroid/widget/LinearLayout;)I
    .locals 2

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 485
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 486
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getMeasuredHeight()I

    move-result p1

    iput p1, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->itemHeight:I

    .line 489
    :cond_0
    iget p1, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->itemHeight:I

    iget v1, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->visibleItems:I

    mul-int/2addr p1, v1

    div-int/lit8 v0, v0, 0x32

    sub-int/2addr p1, v0

    .line 491
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->getSuggestedMinimumHeight()I

    move-result v0

    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    move-result p1

    return p1
.end method

.method private getItemHeight()I
    .locals 2

    .line 499
    iget v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->itemHeight:I

    if-eqz v0, :cond_0

    return v0

    .line 503
    :cond_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->itemsLayout:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_1

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 504
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->itemsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->itemHeight:I

    return v0

    .line 508
    :cond_1
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->getHeight()I

    move-result v0

    iget v1, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->visibleItems:I

    div-int/2addr v0, v1

    return v0
.end method

.method private getItemView(I)Landroid/view/View;
    .locals 3

    .line 899
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->viewAdapter:Lcom/tamsiree/rxui/view/dialog/wheel/WheelViewAdapter;

    if-eqz v0, :cond_3

    invoke-interface {v0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelViewAdapter;->getItemsCount()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 902
    :cond_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->viewAdapter:Lcom/tamsiree/rxui/view/dialog/wheel/WheelViewAdapter;

    invoke-interface {v0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelViewAdapter;->getItemsCount()I

    move-result v0

    .line 903
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->isValidItemIndex(I)Z

    move-result v1

    if-nez v1, :cond_1

    .line 904
    iget-object p1, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->viewAdapter:Lcom/tamsiree/rxui/view/dialog/wheel/WheelViewAdapter;

    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->recycle:Lcom/tamsiree/rxui/view/dialog/wheel/WheelRecycle;

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelRecycle;->getEmptyItem()Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->itemsLayout:Landroid/widget/LinearLayout;

    invoke-interface {p1, v0, v1}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelViewAdapter;->getEmptyItem(Landroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    return-object p1

    :cond_1
    :goto_0
    if-gez p1, :cond_2

    add-int/2addr p1, v0

    goto :goto_0

    .line 911
    :cond_2
    rem-int/2addr p1, v0

    .line 912
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->viewAdapter:Lcom/tamsiree/rxui/view/dialog/wheel/WheelViewAdapter;

    iget-object v1, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->recycle:Lcom/tamsiree/rxui/view/dialog/wheel/WheelRecycle;

    invoke-virtual {v1}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelRecycle;->getItem()Landroid/view/View;

    move-result-object v1

    iget-object v2, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->itemsLayout:Landroid/widget/LinearLayout;

    invoke-interface {v0, p1, v1, v2}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelViewAdapter;->getItem(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    return-object p1

    :cond_3
    :goto_1
    const/4 p1, 0x0

    return-object p1
.end method

.method private getItemsRange()Lcom/tamsiree/rxui/view/dialog/wheel/ItemsRange;
    .locals 5

    .line 753
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->getItemHeight()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 757
    :cond_0
    iget v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->currentItem:I

    const/4 v1, 0x1

    .line 760
    :goto_0
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->getItemHeight()I

    move-result v2

    mul-int/2addr v2, v1

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->getHeight()I

    move-result v3

    if-ge v2, v3, :cond_1

    add-int/lit8 v0, v0, -0x1

    add-int/lit8 v1, v1, 0x2

    goto :goto_0

    .line 765
    :cond_1
    iget v2, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->scrollingOffset:I

    if-eqz v2, :cond_3

    if-lez v2, :cond_2

    add-int/lit8 v0, v0, -0x1

    :cond_2
    add-int/lit8 v1, v1, 0x1

    .line 772
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->getItemHeight()I

    move-result v3

    div-int/2addr v2, v3

    sub-int/2addr v0, v2

    int-to-double v3, v1

    int-to-double v1, v2

    .line 774
    invoke-static {v1, v2}, Ljava/lang/Math;->asin(D)D

    move-result-wide v1

    add-double/2addr v3, v1

    double-to-int v1, v3

    .line 776
    :cond_3
    new-instance v2, Lcom/tamsiree/rxui/view/dialog/wheel/ItemsRange;

    invoke-direct {v2, v0, v1}, Lcom/tamsiree/rxui/view/dialog/wheel/ItemsRange;-><init>(II)V

    return-object v2
.end method

.method private initData(Landroid/content/Context;)V
    .locals 2

    .line 118
    new-instance p1, Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->scrollingListener:Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller$ScrollingListener;

    invoke-direct {p1, v0, v1}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller;-><init>(Landroid/content/Context;Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller$ScrollingListener;)V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->scroller:Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller;

    return-void
.end method

.method private initResourcesIfNecessary()V
    .locals 3

    .line 462
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->centerDrawable:Landroid/graphics/drawable/Drawable;

    if-nez v0, :cond_0

    .line 463
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget v1, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->wheelForeground:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->centerDrawable:Landroid/graphics/drawable/Drawable;

    .line 466
    :cond_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->topShadow:Landroid/graphics/drawable/GradientDrawable;

    if-nez v0, :cond_1

    .line 467
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    sget-object v1, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    iget-object v2, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->SHADOWS_COLORS:[I

    invoke-direct {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->topShadow:Landroid/graphics/drawable/GradientDrawable;

    .line 470
    :cond_1
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->bottomShadow:Landroid/graphics/drawable/GradientDrawable;

    if-nez v0, :cond_2

    .line 471
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    sget-object v1, Landroid/graphics/drawable/GradientDrawable$Orientation;->BOTTOM_TOP:Landroid/graphics/drawable/GradientDrawable$Orientation;

    iget-object v2, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->SHADOWS_COLORS:[I

    invoke-direct {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->bottomShadow:Landroid/graphics/drawable/GradientDrawable;

    .line 474
    :cond_2
    iget v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->wheelBackground:I

    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->setBackgroundResource(I)V

    return-void
.end method

.method private isValidItemIndex(I)Z
    .locals 1

    .line 889
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->viewAdapter:Lcom/tamsiree/rxui/view/dialog/wheel/WheelViewAdapter;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelViewAdapter;->getItemsCount()I

    move-result v0

    if-lez v0, :cond_1

    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->isCyclic:Z

    if-nez v0, :cond_0

    if-ltz p1, :cond_1

    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->viewAdapter:Lcom/tamsiree/rxui/view/dialog/wheel/WheelViewAdapter;

    .line 890
    invoke-interface {v0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelViewAdapter;->getItemsCount()I

    move-result v0

    if-ge p1, v0, :cond_1

    :cond_0
    const/4 p1, 0x1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method private layout(II)V
    .locals 2

    add-int/lit8 p1, p1, -0x14

    .line 583
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->itemsLayout:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1, p1, p2}, Landroid/widget/LinearLayout;->layout(IIII)V

    return-void
.end method

.method private rebuildItems()Z
    .locals 6

    .line 786
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->getItemsRange()Lcom/tamsiree/rxui/view/dialog/wheel/ItemsRange;

    move-result-object v0

    .line 787
    iget-object v1, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->itemsLayout:Landroid/widget/LinearLayout;

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_1

    .line 788
    iget-object v4, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->recycle:Lcom/tamsiree/rxui/view/dialog/wheel/WheelRecycle;

    iget v5, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->firstItem:I

    invoke-virtual {v4, v1, v5, v0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelRecycle;->recycleItems(Landroid/widget/LinearLayout;ILcom/tamsiree/rxui/view/dialog/wheel/ItemsRange;)I

    move-result v1

    .line 789
    iget v4, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->firstItem:I

    if-eq v4, v1, :cond_0

    move v4, v3

    goto :goto_0

    :cond_0
    move v4, v2

    .line 790
    :goto_0
    iput v1, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->firstItem:I

    goto :goto_1

    .line 792
    :cond_1
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->createItemsLayout()V

    move v4, v3

    :goto_1
    if-nez v4, :cond_4

    .line 797
    iget v1, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->firstItem:I

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/dialog/wheel/ItemsRange;->getFirst()I

    move-result v4

    if-ne v1, v4, :cond_3

    iget-object v1, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->itemsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v1

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/dialog/wheel/ItemsRange;->getCount()I

    move-result v4

    if-eq v1, v4, :cond_2

    goto :goto_2

    :cond_2
    move v4, v2

    goto :goto_3

    :cond_3
    :goto_2
    move v4, v3

    .line 800
    :cond_4
    :goto_3
    iget v1, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->firstItem:I

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/dialog/wheel/ItemsRange;->getFirst()I

    move-result v5

    if-le v1, v5, :cond_6

    iget v1, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->firstItem:I

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/dialog/wheel/ItemsRange;->getLast()I

    move-result v5

    if-gt v1, v5, :cond_6

    .line 801
    iget v1, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->firstItem:I

    sub-int/2addr v1, v3

    :goto_4
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/dialog/wheel/ItemsRange;->getFirst()I

    move-result v5

    if-lt v1, v5, :cond_7

    .line 802
    invoke-direct {p0, v1, v3}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->addViewItem(IZ)Z

    move-result v5

    if-nez v5, :cond_5

    goto :goto_5

    .line 805
    :cond_5
    iput v1, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->firstItem:I

    add-int/lit8 v1, v1, -0x1

    goto :goto_4

    .line 808
    :cond_6
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/dialog/wheel/ItemsRange;->getFirst()I

    move-result v1

    iput v1, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->firstItem:I

    .line 811
    :cond_7
    :goto_5
    iget v1, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->firstItem:I

    .line 812
    iget-object v3, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->itemsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v3

    :goto_6
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/dialog/wheel/ItemsRange;->getCount()I

    move-result v5

    if-ge v3, v5, :cond_9

    .line 813
    iget v5, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->firstItem:I

    add-int/2addr v5, v3

    invoke-direct {p0, v5, v2}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->addViewItem(IZ)Z

    move-result v5

    if-nez v5, :cond_8

    iget-object v5, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->itemsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v5}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v5

    if-nez v5, :cond_8

    add-int/lit8 v1, v1, 0x1

    :cond_8
    add-int/lit8 v3, v3, 0x1

    goto :goto_6

    .line 817
    :cond_9
    iput v1, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->firstItem:I

    return v4
.end method

.method private updateView()V
    .locals 2

    .line 826
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->rebuildItems()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 827
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->getWidth()I

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    invoke-direct {p0, v0, v1}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->calculateLayoutWidth(II)I

    .line 828
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->getHeight()I

    move-result v1

    invoke-direct {p0, v0, v1}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->layout(II)V

    :cond_0
    return-void
.end method


# virtual methods
.method public addChangingListener(Lcom/tamsiree/rxui/view/dialog/wheel/OnWheelChangedListener;)V
    .locals 1

    .line 234
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->changingListeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public addClickingListener(Lcom/tamsiree/rxui/view/dialog/wheel/OnWheelClickedListener;)V
    .locals 1

    .line 295
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->clickingListeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public addScrollingListener(Lcom/tamsiree/rxui/view/dialog/wheel/OnWheelScrollListener;)V
    .locals 1

    .line 261
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->scrollingListeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public drawShadows()Z
    .locals 1

    .line 400
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->drawShadows:Z

    return v0
.end method

.method public getCurrentItem()I
    .locals 1

    .line 321
    iget v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->currentItem:I

    return v0
.end method

.method public getViewAdapter()Lcom/tamsiree/rxui/view/dialog/wheel/WheelViewAdapter;
    .locals 1

    .line 195
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->viewAdapter:Lcom/tamsiree/rxui/view/dialog/wheel/WheelViewAdapter;

    return-object v0
.end method

.method public getVisibleItems()I
    .locals 1

    .line 176
    iget v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->visibleItems:I

    return v0
.end method

.method public invalidateWheel(Z)V
    .locals 3

    if-eqz p1, :cond_1

    .line 445
    iget-object p1, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->recycle:Lcom/tamsiree/rxui/view/dialog/wheel/WheelRecycle;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelRecycle;->clearAll()V

    .line 446
    iget-object p1, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->itemsLayout:Landroid/widget/LinearLayout;

    if-eqz p1, :cond_0

    .line 447
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    :cond_0
    const/4 p1, 0x0

    .line 449
    iput p1, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->scrollingOffset:I

    goto :goto_0

    .line 450
    :cond_1
    iget-object p1, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->itemsLayout:Landroid/widget/LinearLayout;

    if-eqz p1, :cond_2

    .line 452
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->recycle:Lcom/tamsiree/rxui/view/dialog/wheel/WheelRecycle;

    iget v1, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->firstItem:I

    new-instance v2, Lcom/tamsiree/rxui/view/dialog/wheel/ItemsRange;

    invoke-direct {v2}, Lcom/tamsiree/rxui/view/dialog/wheel/ItemsRange;-><init>()V

    invoke-virtual {v0, p1, v1, v2}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelRecycle;->recycleItems(Landroid/widget/LinearLayout;ILcom/tamsiree/rxui/view/dialog/wheel/ItemsRange;)I

    .line 455
    :cond_2
    :goto_0
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->invalidate()V

    return-void
.end method

.method public isCyclic()Z
    .locals 1

    .line 383
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->isCyclic:Z

    return v0
.end method

.method protected notifyChangingListeners(II)V
    .locals 2

    .line 251
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->changingListeners:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/tamsiree/rxui/view/dialog/wheel/OnWheelChangedListener;

    .line 252
    invoke-interface {v1, p0, p1, p2}, Lcom/tamsiree/rxui/view/dialog/wheel/OnWheelChangedListener;->onChanged(Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;II)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method protected notifyClickListenersAboutClick(I)V
    .locals 2

    .line 310
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->clickingListeners:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/tamsiree/rxui/view/dialog/wheel/OnWheelClickedListener;

    .line 311
    invoke-interface {v1, p0, p1}, Lcom/tamsiree/rxui/view/dialog/wheel/OnWheelClickedListener;->onItemClicked(Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;I)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method protected notifyScrollingListenersAboutEnd()V
    .locals 2

    .line 285
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->scrollingListeners:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/tamsiree/rxui/view/dialog/wheel/OnWheelScrollListener;

    .line 286
    invoke-interface {v1, p0}, Lcom/tamsiree/rxui/view/dialog/wheel/OnWheelScrollListener;->onScrollingFinished(Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method protected notifyScrollingListenersAboutStart()V
    .locals 2

    .line 276
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->scrollingListeners:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/tamsiree/rxui/view/dialog/wheel/OnWheelScrollListener;

    .line 277
    invoke-interface {v1, p0}, Lcom/tamsiree/rxui/view/dialog/wheel/OnWheelScrollListener;->onScrollingStarted(Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 1

    .line 588
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 590
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->viewAdapter:Lcom/tamsiree/rxui/view/dialog/wheel/WheelViewAdapter;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelViewAdapter;->getItemsCount()I

    move-result v0

    if-lez v0, :cond_0

    .line 591
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->updateView()V

    .line 593
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->drawItems(Landroid/graphics/Canvas;)V

    .line 594
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->drawCenterRect(Landroid/graphics/Canvas;)V

    .line 597
    :cond_0
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->drawShadows:Z

    if-eqz v0, :cond_1

    .line 598
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->drawShadows(Landroid/graphics/Canvas;)V

    :cond_1
    return-void
.end method

.method protected onLayout(ZIIII)V
    .locals 0

    sub-int/2addr p4, p2

    sub-int/2addr p5, p3

    .line 572
    invoke-direct {p0, p4, p5}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->layout(II)V

    return-void
.end method

.method protected onMeasure(II)V
    .locals 3

    .line 547
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v0

    .line 548
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v1

    .line 549
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    .line 550
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    .line 552
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->buildViewForMeasuring()V

    .line 554
    invoke-direct {p0, p1, v0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->calculateLayoutWidth(II)I

    move-result p1

    const/high16 v0, 0x40000000    # 2.0f

    if-ne v1, v0, :cond_0

    goto :goto_0

    .line 560
    :cond_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->itemsLayout:Landroid/widget/LinearLayout;

    invoke-direct {p0, v0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->getDesiredHeight(Landroid/widget/LinearLayout;)I

    move-result v0

    const/high16 v2, -0x80000000

    if-ne v1, v2, :cond_1

    .line 563
    invoke-static {v0, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    goto :goto_0

    :cond_1
    move p2, v0

    .line 567
    :goto_0
    invoke-virtual {p0, p1, p2}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->setMeasuredDimension(II)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 3

    .line 643
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->isEnabled()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_5

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->getViewAdapter()Lcom/tamsiree/rxui/view/dialog/wheel/WheelViewAdapter;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_2

    .line 647
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v2, 0x2

    if-eq v0, v1, :cond_2

    if-eq v0, v2, :cond_1

    goto :goto_1

    .line 649
    :cond_1
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 650
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    invoke-interface {v0, v1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    goto :goto_1

    .line 655
    :cond_2
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->isScrollingPerformed:Z

    if-nez v0, :cond_4

    .line 656
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    float-to-int v0, v0

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->getHeight()I

    move-result v1

    div-int/2addr v1, v2

    sub-int/2addr v0, v1

    if-lez v0, :cond_3

    .line 658
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->getItemHeight()I

    move-result v1

    div-int/2addr v1, v2

    add-int/2addr v0, v1

    goto :goto_0

    .line 660
    :cond_3
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->getItemHeight()I

    move-result v1

    div-int/2addr v1, v2

    sub-int/2addr v0, v1

    .line 662
    :goto_0
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->getItemHeight()I

    move-result v1

    div-int/2addr v0, v1

    if-eqz v0, :cond_4

    .line 663
    iget v1, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->currentItem:I

    add-int/2addr v1, v0

    invoke-direct {p0, v1}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->isValidItemIndex(I)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 664
    iget v1, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->currentItem:I

    add-int/2addr v1, v0

    invoke-virtual {p0, v1}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->notifyClickListenersAboutClick(I)V

    .line 670
    :cond_4
    :goto_1
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->scroller:Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller;

    invoke-virtual {v0, p1}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    :cond_5
    :goto_2
    return v1
.end method

.method public removeChangingListener(Lcom/tamsiree/rxui/view/dialog/wheel/OnWheelChangedListener;)V
    .locals 1

    .line 242
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->changingListeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public removeClickingListener(Lcom/tamsiree/rxui/view/dialog/wheel/OnWheelClickedListener;)V
    .locals 1

    .line 303
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->clickingListeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public removeScrollingListener(Lcom/tamsiree/rxui/view/dialog/wheel/OnWheelScrollListener;)V
    .locals 1

    .line 269
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->scrollingListeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public scroll(II)V
    .locals 1

    .line 744
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->getItemHeight()I

    move-result v0

    mul-int/2addr p1, v0

    iget v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->scrollingOffset:I

    sub-int/2addr p1, v0

    .line 745
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->scroller:Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller;

    invoke-virtual {v0, p1, p2}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller;->scroll(II)V

    return-void
.end method

.method public setCurrentItem(I)V
    .locals 1

    const/4 v0, 0x0

    .line 375
    invoke-virtual {p0, p1, v0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->setCurrentItem(IZ)V

    return-void
.end method

.method public setCurrentItem(IZ)V
    .locals 4

    .line 331
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->viewAdapter:Lcom/tamsiree/rxui/view/dialog/wheel/WheelViewAdapter;

    if-eqz v0, :cond_7

    invoke-interface {v0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelViewAdapter;->getItemsCount()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_2

    .line 335
    :cond_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->viewAdapter:Lcom/tamsiree/rxui/view/dialog/wheel/WheelViewAdapter;

    invoke-interface {v0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelViewAdapter;->getItemsCount()I

    move-result v0

    if-ltz p1, :cond_1

    if-lt p1, v0, :cond_3

    .line 337
    :cond_1
    iget-boolean v1, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->isCyclic:Z

    if-eqz v1, :cond_7

    :goto_0
    if-gez p1, :cond_2

    add-int/2addr p1, v0

    goto :goto_0

    .line 341
    :cond_2
    rem-int/2addr p1, v0

    .line 346
    :cond_3
    iget v1, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->currentItem:I

    if-eq p1, v1, :cond_7

    const/4 v2, 0x0

    if-eqz p2, :cond_6

    sub-int p2, p1, v1

    .line 349
    iget-boolean v3, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->isCyclic:Z

    if-eqz v3, :cond_5

    .line 350
    invoke-static {p1, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    add-int/2addr v0, v1

    iget v1, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->currentItem:I

    invoke-static {p1, v1}, Ljava/lang/Math;->max(II)I

    move-result p1

    sub-int/2addr v0, p1

    .line 351
    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    move-result p1

    if-ge v0, p1, :cond_5

    if-gez p2, :cond_4

    move p2, v0

    goto :goto_1

    :cond_4
    neg-int p1, v0

    move p2, p1

    .line 355
    :cond_5
    :goto_1
    invoke-virtual {p0, p2, v2}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->scroll(II)V

    return-void

    .line 357
    :cond_6
    iput v2, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->scrollingOffset:I

    .line 360
    iput p1, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->currentItem:I

    .line 362
    invoke-virtual {p0, v1, p1}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->notifyChangingListeners(II)V

    .line 364
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->invalidate()V

    :cond_7
    :goto_2
    return-void
.end method

.method public setCyclic(Z)V
    .locals 0

    .line 391
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->isCyclic:Z

    const/4 p1, 0x0

    .line 392
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->invalidateWheel(Z)V

    return-void
.end method

.method public setDrawShadows(Z)V
    .locals 0

    .line 408
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->drawShadows:Z

    return-void
.end method

.method public setInterpolator(Landroid/view/animation/Interpolator;)V
    .locals 1

    .line 167
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->scroller:Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller;

    invoke-virtual {v0, p1}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller;->setInterpolator(Landroid/view/animation/Interpolator;)V

    return-void
.end method

.method public setShadowColor(III)V
    .locals 0

    .line 418
    filled-new-array {p1, p2, p3}, [I

    move-result-object p1

    iput-object p1, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->SHADOWS_COLORS:[I

    return-void
.end method

.method public setViewAdapter(Lcom/tamsiree/rxui/view/dialog/wheel/WheelViewAdapter;)V
    .locals 2

    .line 218
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->viewAdapter:Lcom/tamsiree/rxui/view/dialog/wheel/WheelViewAdapter;

    if-eqz v0, :cond_0

    .line 219
    iget-object v1, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->dataObserver:Landroid/database/DataSetObserver;

    invoke-interface {v0, v1}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelViewAdapter;->unregisterDataSetObserver(Landroid/database/DataSetObserver;)V

    .line 221
    :cond_0
    iput-object p1, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->viewAdapter:Lcom/tamsiree/rxui/view/dialog/wheel/WheelViewAdapter;

    if-eqz p1, :cond_1

    .line 223
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->dataObserver:Landroid/database/DataSetObserver;

    invoke-interface {p1, v0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelViewAdapter;->registerDataSetObserver(Landroid/database/DataSetObserver;)V

    :cond_1
    const/4 p1, 0x1

    .line 226
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->invalidateWheel(Z)V

    return-void
.end method

.method public setVisibleItems(I)V
    .locals 0

    .line 187
    iput p1, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->visibleItems:I

    return-void
.end method

.method public setWheelBackground(I)V
    .locals 0

    .line 426
    iput p1, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->wheelBackground:I

    .line 427
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->setBackgroundResource(I)V

    return-void
.end method

.method public setWheelForeground(I)V
    .locals 1

    .line 435
    iput p1, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->wheelForeground:I

    .line 436
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    iget v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->wheelForeground:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->centerDrawable:Landroid/graphics/drawable/Drawable;

    return-void
.end method

.method public stopScrolling()V
    .locals 1

    .line 919
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->scroller:Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller;

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller;->stopScrolling()V

    return-void
.end method
