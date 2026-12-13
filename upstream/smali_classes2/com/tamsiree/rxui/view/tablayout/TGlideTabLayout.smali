.class public Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;
.super Landroid/widget/HorizontalScrollView;
.source "TGlideTabLayout.java"

# interfaces
.implements Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout$InnerPagerAdapter;
    }
.end annotation


# static fields
.field private static final STYLE_BLOCK:I = 0x2

.field private static final STYLE_NORMAL:I = 0x0

.field private static final STYLE_TRIANGLE:I = 0x1

.field private static final TEXT_BOLD_BOTH:I = 0x2

.field private static final TEXT_BOLD_NONE:I = 0x0

.field private static final TEXT_BOLD_WHEN_SELECT:I = 0x1


# instance fields
.field private mContext:Landroid/content/Context;

.field private mCurrentPositionOffset:F

.field private mCurrentTab:I

.field private mDividerColor:I

.field private mDividerPadding:F

.field private mDividerPaint:Landroid/graphics/Paint;

.field private mDividerWidth:F

.field private mHeight:I

.field private mIndicatorColor:I

.field private mIndicatorCornerRadius:F

.field private mIndicatorDrawable:Landroid/graphics/drawable/GradientDrawable;

.field private mIndicatorGravity:I

.field private mIndicatorHeight:F

.field private mIndicatorMarginBottom:F

.field private mIndicatorMarginLeft:F

.field private mIndicatorMarginRight:F

.field private mIndicatorMarginTop:F

.field private mIndicatorRect:Landroid/graphics/Rect;

.field private mIndicatorStyle:I

.field private mIndicatorWidth:F

.field private mIndicatorWidthEqualTitle:Z

.field private mInitSetMap:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private mLastScrollX:I

.field private mListener:Lcom/tamsiree/rxui/view/tablayout/listener/OnTabSelectListener;

.field private mRectPaint:Landroid/graphics/Paint;

.field private mSnapOnTabClick:Z

.field private mTabCount:I

.field private mTabPadding:F

.field private mTabRect:Landroid/graphics/Rect;

.field private mTabSpaceEqual:Z

.field private mTabWidth:F

.field private mTabsContainer:Landroid/widget/LinearLayout;

.field private mTextAllCaps:Z

.field private mTextBold:I

.field private mTextPaint:Landroid/graphics/Paint;

.field private mTextSelectColor:I

.field private mTextUnselectColor:I

.field private mTextsize:F

.field private mTitles:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mTrianglePaint:Landroid/graphics/Paint;

.field private mTrianglePath:Landroid/graphics/Path;

.field private mUnderlineColor:I

.field private mUnderlineGravity:I

.field private mUnderlineHeight:F

.field private mViewPager:Landroidx/viewpager/widget/ViewPager;

.field private margin:F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 115
    invoke-direct {p0, p1, v0, v1}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 119
    invoke-direct {p0, p1, p2, v0}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 2

    .line 123
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 60
    new-instance p3, Landroid/graphics/Rect;

    invoke-direct {p3}, Landroid/graphics/Rect;-><init>()V

    iput-object p3, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorRect:Landroid/graphics/Rect;

    .line 64
    new-instance p3, Landroid/graphics/Rect;

    invoke-direct {p3}, Landroid/graphics/Rect;-><init>()V

    iput-object p3, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTabRect:Landroid/graphics/Rect;

    .line 65
    new-instance p3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    iput-object p3, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorDrawable:Landroid/graphics/drawable/GradientDrawable;

    .line 66
    new-instance p3, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p3, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p3, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mRectPaint:Landroid/graphics/Paint;

    .line 67
    new-instance p3, Landroid/graphics/Paint;

    invoke-direct {p3, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p3, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mDividerPaint:Landroid/graphics/Paint;

    .line 68
    new-instance p3, Landroid/graphics/Paint;

    invoke-direct {p3, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p3, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTrianglePaint:Landroid/graphics/Paint;

    .line 69
    new-instance p3, Landroid/graphics/Path;

    invoke-direct {p3}, Landroid/graphics/Path;-><init>()V

    iput-object p3, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTrianglePath:Landroid/graphics/Path;

    const/4 p3, 0x0

    .line 70
    iput p3, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorStyle:I

    .line 110
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTextPaint:Landroid/graphics/Paint;

    .line 111
    new-instance v1, Landroid/util/SparseArray;

    invoke-direct {v1}, Landroid/util/SparseArray;-><init>()V

    iput-object v1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mInitSetMap:Landroid/util/SparseArray;

    .line 124
    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->setFillViewport(Z)V

    .line 125
    invoke-virtual {p0, p3}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->setWillNotDraw(Z)V

    .line 126
    invoke-virtual {p0, p3}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->setClipChildren(Z)V

    .line 127
    invoke-virtual {p0, p3}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->setClipToPadding(Z)V

    .line 129
    iput-object p1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mContext:Landroid/content/Context;

    .line 130
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    .line 131
    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->addView(Landroid/view/View;)V

    .line 133
    invoke-direct {p0, p1, p2}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->obtainAttributes(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 136
    const-string v0, "http://schemas.android.com/apk/res/android"

    const-string v1, "layout_height"

    invoke-interface {p2, v0, v1}, Landroid/util/AttributeSet;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 138
    const-string v1, "-1"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 139
    :cond_0
    const-string v1, "-2"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    :goto_0
    return-void

    :cond_1
    const v0, 0x10100f5

    .line 141
    filled-new-array {v0}, [I

    move-result-object v0

    .line 142
    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    const/4 p2, -0x2

    .line 143
    invoke-virtual {p1, p3, p2}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mHeight:I

    .line 144
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method

.method static synthetic access$000(Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;)Landroid/widget/LinearLayout;
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$100(Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;)Landroidx/viewpager/widget/ViewPager;
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    return-object p0
.end method

.method static synthetic access$200(Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;)Z
    .locals 0

    .line 40
    iget-boolean p0, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mSnapOnTabClick:Z

    return p0
.end method

.method static synthetic access$300(Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;)Lcom/tamsiree/rxui/view/tablayout/listener/OnTabSelectListener;
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mListener:Lcom/tamsiree/rxui/view/tablayout/listener/OnTabSelectListener;

    return-object p0
.end method

.method private addTab(ILjava/lang/String;Landroid/view/View;)V
    .locals 3

    .line 278
    sget v0, Lcom/tamsiree/rxui/R$id;->tv_tab_title:I

    invoke-virtual {p3, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    if-eqz v0, :cond_0

    if-eqz p2, :cond_0

    .line 280
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 283
    :cond_0
    new-instance p2, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout$1;

    invoke-direct {p2, p0}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout$1;-><init>(Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;)V

    invoke-virtual {p3, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 308
    iget-boolean p2, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTabSpaceEqual:Z

    const/4 v0, -0x1

    if-eqz p2, :cond_1

    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {p2, v1, v0, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    goto :goto_0

    :cond_1
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {p2, v1, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 311
    :goto_0
    iget v1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTabWidth:F

    const/4 v2, 0x0

    cmpl-float v1, v1, v2

    if-lez v1, :cond_2

    .line 312
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    iget v1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTabWidth:F

    float-to-int v1, v1

    invoke-direct {p2, v1, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 315
    :cond_2
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p3, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private calcIndicatorRect()V
    .locals 9

    .line 406
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    iget v1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mCurrentTab:I

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 407
    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v1

    int-to-float v1, v1

    .line 408
    invoke-virtual {v0}, Landroid/view/View;->getRight()I

    move-result v2

    int-to-float v2, v2

    .line 411
    iget v3, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorStyle:I

    const/high16 v4, 0x40000000    # 2.0f

    if-nez v3, :cond_0

    iget-boolean v3, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorWidthEqualTitle:Z

    if-eqz v3, :cond_0

    .line 412
    sget v3, Lcom/tamsiree/rxui/R$id;->tv_tab_title:I

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 413
    iget-object v5, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTextPaint:Landroid/graphics/Paint;

    iget v6, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTextsize:F

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 414
    iget-object v5, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTextPaint:Landroid/graphics/Paint;

    invoke-virtual {v3}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v3

    sub-float v5, v2, v1

    sub-float/2addr v5, v3

    div-float/2addr v5, v4

    .line 415
    iput v5, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->margin:F

    .line 418
    :cond_0
    iget v3, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mCurrentTab:I

    iget v5, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTabCount:I

    add-int/lit8 v5, v5, -0x1

    if-ge v3, v5, :cond_1

    .line 419
    iget-object v5, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    add-int/lit8 v3, v3, 0x1

    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 420
    invoke-virtual {v3}, Landroid/view/View;->getLeft()I

    move-result v5

    int-to-float v5, v5

    .line 421
    invoke-virtual {v3}, Landroid/view/View;->getRight()I

    move-result v6

    int-to-float v6, v6

    .line 423
    iget v7, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mCurrentPositionOffset:F

    sub-float v8, v5, v1

    mul-float/2addr v8, v7

    add-float/2addr v1, v8

    sub-float v8, v6, v2

    mul-float/2addr v7, v8

    add-float/2addr v2, v7

    .line 427
    iget v7, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorStyle:I

    if-nez v7, :cond_1

    iget-boolean v7, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorWidthEqualTitle:Z

    if-eqz v7, :cond_1

    .line 428
    sget v7, Lcom/tamsiree/rxui/R$id;->tv_tab_title:I

    invoke-virtual {v3, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 429
    iget-object v7, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTextPaint:Landroid/graphics/Paint;

    iget v8, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTextsize:F

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 430
    iget-object v7, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTextPaint:Landroid/graphics/Paint;

    invoke-virtual {v3}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v7, v3}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v3

    sub-float/2addr v6, v5

    sub-float/2addr v6, v3

    div-float/2addr v6, v4

    .line 432
    iget v3, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->margin:F

    iget v5, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mCurrentPositionOffset:F

    sub-float/2addr v6, v3

    mul-float/2addr v5, v6

    add-float/2addr v3, v5

    iput v3, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->margin:F

    .line 436
    :cond_1
    iget-object v3, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorRect:Landroid/graphics/Rect;

    float-to-int v5, v1

    iput v5, v3, Landroid/graphics/Rect;->left:I

    .line 437
    iget-object v3, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorRect:Landroid/graphics/Rect;

    float-to-int v6, v2

    iput v6, v3, Landroid/graphics/Rect;->right:I

    .line 439
    iget v3, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorStyle:I

    if-nez v3, :cond_2

    iget-boolean v3, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorWidthEqualTitle:Z

    if-eqz v3, :cond_2

    .line 440
    iget-object v3, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorRect:Landroid/graphics/Rect;

    iget v7, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->margin:F

    add-float/2addr v1, v7

    const/high16 v7, 0x3f800000    # 1.0f

    sub-float/2addr v1, v7

    float-to-int v1, v1

    iput v1, v3, Landroid/graphics/Rect;->left:I

    .line 441
    iget-object v1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorRect:Landroid/graphics/Rect;

    iget v3, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->margin:F

    sub-float/2addr v2, v3

    sub-float/2addr v2, v7

    float-to-int v2, v2

    iput v2, v1, Landroid/graphics/Rect;->right:I

    .line 444
    :cond_2
    iget-object v1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTabRect:Landroid/graphics/Rect;

    iput v5, v1, Landroid/graphics/Rect;->left:I

    .line 445
    iget-object v1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTabRect:Landroid/graphics/Rect;

    iput v6, v1, Landroid/graphics/Rect;->right:I

    .line 447
    iget v1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorWidth:F

    const/4 v2, 0x0

    cmpg-float v1, v1, v2

    if-gez v1, :cond_3

    return-void

    .line 450
    :cond_3
    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v2

    int-to-float v2, v2

    iget v3, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorWidth:F

    sub-float/2addr v2, v3

    div-float/2addr v2, v4

    add-float/2addr v1, v2

    .line 452
    iget v2, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mCurrentTab:I

    iget v3, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTabCount:I

    add-int/lit8 v3, v3, -0x1

    if-ge v2, v3, :cond_4

    .line 453
    iget-object v3, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 454
    iget v3, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mCurrentPositionOffset:F

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    add-int/2addr v0, v2

    int-to-float v0, v0

    mul-float/2addr v3, v0

    add-float/2addr v1, v3

    .line 457
    :cond_4
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorRect:Landroid/graphics/Rect;

    float-to-int v1, v1

    iput v1, v0, Landroid/graphics/Rect;->left:I

    .line 458
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorRect:Landroid/graphics/Rect;

    iget v1, v0, Landroid/graphics/Rect;->left:I

    int-to-float v1, v1

    iget v2, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorWidth:F

    add-float/2addr v1, v2

    float-to-int v1, v1

    iput v1, v0, Landroid/graphics/Rect;->right:I

    return-void
.end method

.method private obtainAttributes(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 7

    .line 149
    sget-object v0, Lcom/tamsiree/rxui/R$styleable;->TGlideTabLayout:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 151
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TGlideTabLayout_indicator_style:I

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorStyle:I

    .line 152
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TGlideTabLayout_indicator_color:I

    iget v1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorStyle:I

    const-string v2, "#ffffff"

    const/4 v3, 0x2

    if-ne v1, v3, :cond_0

    const-string v1, "#4B6A87"

    goto :goto_0

    :cond_0
    move-object v1, v2

    :goto_0
    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorColor:I

    .line 153
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TGlideTabLayout_indicator_height:I

    iget v1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorStyle:I

    const/4 v4, 0x1

    if-ne v1, v4, :cond_1

    const/high16 v1, 0x40800000    # 4.0f

    goto :goto_2

    :cond_1
    if-ne v1, v3, :cond_2

    const/4 v1, -0x1

    goto :goto_1

    :cond_2
    move v1, v3

    :goto_1
    int-to-float v1, v1

    .line 154
    :goto_2
    invoke-virtual {p0, v1}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->dp2px(F)I

    move-result v1

    int-to-float v1, v1

    .line 153
    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorHeight:F

    .line 155
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TGlideTabLayout_indicator_width:I

    iget v1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorStyle:I

    const/high16 v5, -0x40800000    # -1.0f

    if-ne v1, v4, :cond_3

    const/high16 v1, 0x41200000    # 10.0f

    goto :goto_3

    :cond_3
    move v1, v5

    :goto_3
    invoke-virtual {p0, v1}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->dp2px(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorWidth:F

    .line 156
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TGlideTabLayout_indicator_corner_radius:I

    iget v1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorStyle:I

    const/4 v4, 0x0

    if-ne v1, v3, :cond_4

    move v1, v5

    goto :goto_4

    :cond_4
    move v1, v4

    :goto_4
    invoke-virtual {p0, v1}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->dp2px(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorCornerRadius:F

    .line 157
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TGlideTabLayout_indicator_margin_left:I

    invoke-virtual {p0, v4}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->dp2px(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorMarginLeft:F

    .line 158
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TGlideTabLayout_indicator_margin_top:I

    iget v1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorStyle:I

    const/high16 v6, 0x40e00000    # 7.0f

    if-ne v1, v3, :cond_5

    move v1, v6

    goto :goto_5

    :cond_5
    move v1, v4

    :goto_5
    invoke-virtual {p0, v1}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->dp2px(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorMarginTop:F

    .line 159
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TGlideTabLayout_indicator_margin_right:I

    invoke-virtual {p0, v4}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->dp2px(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorMarginRight:F

    .line 160
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TGlideTabLayout_indicator_margin_bottom:I

    iget v1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorStyle:I

    if-ne v1, v3, :cond_6

    goto :goto_6

    :cond_6
    move v6, v4

    :goto_6
    invoke-virtual {p0, v6}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->dp2px(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorMarginBottom:F

    .line 161
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TGlideTabLayout_indicator_gravity:I

    const/16 v1, 0x50

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorGravity:I

    .line 162
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TGlideTabLayout_indicator_width_equal_title:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    iput-boolean p2, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorWidthEqualTitle:Z

    .line 164
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TGlideTabLayout_underline_color:I

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {p1, p2, v3}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mUnderlineColor:I

    .line 165
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TGlideTabLayout_underline_height:I

    invoke-virtual {p0, v4}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->dp2px(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {p1, p2, v3}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mUnderlineHeight:F

    .line 166
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TGlideTabLayout_underline_gravity:I

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mUnderlineGravity:I

    .line 168
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TGlideTabLayout_divider_color:I

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mDividerColor:I

    .line 169
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TGlideTabLayout_divider_width:I

    invoke-virtual {p0, v4}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->dp2px(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mDividerWidth:F

    .line 170
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TGlideTabLayout_divider_padding:I

    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {p0, v1}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->dp2px(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mDividerPadding:F

    .line 172
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TGlideTabLayout_titlesize:I

    const/high16 v1, 0x41600000    # 14.0f

    invoke-virtual {p0, v1}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->sp2px(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTextsize:F

    .line 173
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TGlideTabLayout_textSelectColor:I

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTextSelectColor:I

    .line 174
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TGlideTabLayout_textUnSelectColor:I

    const-string v1, "#AAffffff"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTextUnselectColor:I

    .line 175
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TGlideTabLayout_textBold:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTextBold:I

    .line 176
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TGlideTabLayout_textAllCaps:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    iput-boolean p2, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTextAllCaps:Z

    .line 178
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TGlideTabLayout_tab_space_equal:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    iput-boolean p2, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTabSpaceEqual:Z

    .line 179
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TGlideTabLayout_tab_width:I

    invoke-virtual {p0, v5}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->dp2px(F)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTabWidth:F

    .line 180
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TGlideTabLayout_tab_padding:I

    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTabSpaceEqual:Z

    if-nez v0, :cond_8

    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTabWidth:F

    cmpl-float v0, v0, v4

    if-lez v0, :cond_7

    goto :goto_7

    :cond_7
    const/high16 v0, 0x41a00000    # 20.0f

    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->dp2px(F)I

    move-result v0

    goto :goto_8

    :cond_8
    :goto_7
    invoke-virtual {p0, v4}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->dp2px(F)I

    move-result v0

    :goto_8
    int-to-float v0, v0

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTabPadding:F

    .line 182
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method

.method private scrollToCurrentTab()V
    .locals 3

    .line 365
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTabCount:I

    if-gtz v0, :cond_0

    goto :goto_0

    .line 369
    :cond_0
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mCurrentPositionOffset:F

    iget-object v1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    iget v2, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mCurrentTab:I

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v0, v1

    float-to-int v0, v0

    .line 371
    iget-object v1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    iget v2, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mCurrentTab:I

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getLeft()I

    move-result v1

    add-int/2addr v1, v0

    .line 373
    iget v2, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mCurrentTab:I

    if-gtz v2, :cond_1

    if-lez v0, :cond_2

    .line 375
    :cond_1
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->getWidth()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->getPaddingLeft()I

    move-result v2

    sub-int/2addr v0, v2

    sub-int/2addr v1, v0

    .line 376
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->calcIndicatorRect()V

    .line 377
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTabRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->right:I

    iget-object v2, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTabRect:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->left:I

    sub-int/2addr v0, v2

    div-int/lit8 v0, v0, 0x2

    add-int/2addr v1, v0

    .line 380
    :cond_2
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mLastScrollX:I

    if-eq v1, v0, :cond_3

    .line 381
    iput v1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mLastScrollX:I

    const/4 v0, 0x0

    .line 386
    invoke-virtual {p0, v1, v0}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->scrollTo(II)V

    :cond_3
    :goto_0
    return-void
.end method

.method private updateTabSelection(I)V
    .locals 6

    const/4 v0, 0x0

    move v1, v0

    .line 391
    :goto_0
    iget v2, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTabCount:I

    if-ge v1, v2, :cond_3

    .line 392
    iget-object v2, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    const/4 v3, 0x1

    if-ne v1, p1, :cond_0

    move v4, v3

    goto :goto_1

    :cond_0
    move v4, v0

    .line 394
    :goto_1
    sget v5, Lcom/tamsiree/rxui/R$id;->tv_tab_title:I

    invoke-virtual {v2, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    if-eqz v2, :cond_2

    if-eqz v4, :cond_1

    .line 397
    iget v5, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTextSelectColor:I

    goto :goto_2

    :cond_1
    iget v5, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTextUnselectColor:I

    :goto_2
    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 398
    iget v5, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTextBold:I

    if-ne v5, v3, :cond_2

    .line 399
    invoke-virtual {v2}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v2

    invoke-virtual {v2, v4}, Landroid/text/TextPaint;->setFakeBoldText(Z)V

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    return-void
.end method

.method private updateTabStyles()V
    .locals 5

    const/4 v0, 0x0

    move v1, v0

    .line 319
    :goto_0
    iget v2, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTabCount:I

    if-ge v1, v2, :cond_4

    .line 320
    iget-object v2, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 322
    sget v3, Lcom/tamsiree/rxui/R$id;->tv_tab_title:I

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    if-eqz v2, :cond_3

    .line 324
    iget v3, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mCurrentTab:I

    if-ne v1, v3, :cond_0

    iget v3, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTextSelectColor:I

    goto :goto_1

    :cond_0
    iget v3, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTextUnselectColor:I

    :goto_1
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 325
    iget v3, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTextsize:F

    invoke-virtual {v2, v0, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 326
    iget v3, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTabPadding:F

    float-to-int v4, v3

    float-to-int v3, v3

    invoke-virtual {v2, v4, v0, v3, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 327
    iget-boolean v3, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTextAllCaps:Z

    if-eqz v3, :cond_1

    .line 328
    invoke-virtual {v2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 331
    :cond_1
    iget v3, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTextBold:I

    const/4 v4, 0x2

    if-ne v3, v4, :cond_2

    .line 332
    invoke-virtual {v2}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setFakeBoldText(Z)V

    goto :goto_2

    :cond_2
    if-nez v3, :cond_3

    .line 334
    invoke-virtual {v2}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/text/TextPaint;->setFakeBoldText(Z)V

    :cond_3
    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_4
    return-void
.end method


# virtual methods
.method public addNewTab(Ljava/lang/String;)V
    .locals 3

    .line 262
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mContext:Landroid/content/Context;

    sget v1, Lcom/tamsiree/rxui/R$layout;->layout_tab:I

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 263
    iget-object v1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTitles:Ljava/util/ArrayList;

    if-eqz v1, :cond_0

    .line 264
    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 267
    :cond_0
    iget-object p1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTitles:Ljava/util/ArrayList;

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {p1}, Landroidx/viewpager/widget/ViewPager;->getAdapter()Landroidx/viewpager/widget/PagerAdapter;

    move-result-object p1

    iget v1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTabCount:I

    invoke-virtual {p1, v1}, Landroidx/viewpager/widget/PagerAdapter;->getPageTitle(I)Ljava/lang/CharSequence;

    move-result-object p1

    goto :goto_0

    :cond_1
    iget v1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTabCount:I

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    .line 268
    :goto_0
    iget v1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTabCount:I

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, v1, p1, v0}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->addTab(ILjava/lang/String;Landroid/view/View;)V

    .line 269
    iget-object p1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTitles:Ljava/util/ArrayList;

    if-nez p1, :cond_2

    iget-object p1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {p1}, Landroidx/viewpager/widget/ViewPager;->getAdapter()Landroidx/viewpager/widget/PagerAdapter;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/viewpager/widget/PagerAdapter;->getCount()I

    move-result p1

    goto :goto_1

    :cond_2
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    :goto_1
    iput p1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTabCount:I

    .line 271
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->updateTabStyles()V

    return-void
.end method

.method protected dp2px(F)I
    .locals 1

    .line 896
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    const/high16 v0, 0x3f000000    # 0.5f

    add-float/2addr p1, v0

    float-to-int p1, p1

    return p1
.end method

.method public getCurrentTab()I
    .locals 1

    .line 588
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mCurrentTab:I

    return v0
.end method

.method public getDividerColor()I
    .locals 1

    .line 705
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mDividerColor:I

    return v0
.end method

.method public getDividerPadding()F
    .locals 1

    .line 723
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mDividerPadding:F

    return v0
.end method

.method public getDividerWidth()F
    .locals 1

    .line 714
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mDividerWidth:F

    return v0
.end method

.method public getIndicatorColor()I
    .locals 1

    .line 635
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorColor:I

    return v0
.end method

.method public getIndicatorCornerRadius()F
    .locals 1

    .line 662
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorCornerRadius:F

    return v0
.end method

.method public getIndicatorHeight()F
    .locals 1

    .line 644
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorHeight:F

    return v0
.end method

.method public getIndicatorMarginBottom()F
    .locals 1

    .line 683
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorMarginBottom:F

    return v0
.end method

.method public getIndicatorMarginLeft()F
    .locals 1

    .line 671
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorMarginLeft:F

    return v0
.end method

.method public getIndicatorMarginRight()F
    .locals 1

    .line 679
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorMarginRight:F

    return v0
.end method

.method public getIndicatorMarginTop()F
    .locals 1

    .line 675
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorMarginTop:F

    return v0
.end method

.method public getIndicatorStyle()I
    .locals 1

    .line 599
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorStyle:I

    return v0
.end method

.method public getIndicatorWidth()F
    .locals 1

    .line 653
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorWidth:F

    return v0
.end method

.method public getTMsgView(I)Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;
    .locals 1

    .line 861
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTabCount:I

    if-lt p1, v0, :cond_0

    add-int/lit8 p1, v0, -0x1

    .line 864
    :cond_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    .line 865
    sget v0, Lcom/tamsiree/rxui/R$id;->rtv_msg_tip:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;

    return-object p1
.end method

.method public getTabCount()I
    .locals 1

    .line 584
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTabCount:I

    return v0
.end method

.method public getTabPadding()F
    .locals 1

    .line 608
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTabPadding:F

    return v0
.end method

.method public getTabWidth()F
    .locals 1

    .line 626
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTabWidth:F

    return v0
.end method

.method public getTextBold()I
    .locals 1

    .line 759
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTextBold:I

    return v0
.end method

.method public getTextSelectColor()I
    .locals 1

    .line 741
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTextSelectColor:I

    return v0
.end method

.method public getTextUnselectColor()I
    .locals 1

    .line 750
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTextUnselectColor:I

    return v0
.end method

.method public getTextsize()F
    .locals 1

    .line 732
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTextsize:F

    return v0
.end method

.method public getTitleView(I)Landroid/widget/TextView;
    .locals 1

    .line 779
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    .line 780
    sget v0, Lcom/tamsiree/rxui/R$id;->tv_tab_title:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    return-object p1
.end method

.method public getUnderlineColor()I
    .locals 1

    .line 687
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mUnderlineColor:I

    return v0
.end method

.method public getUnderlineHeight()F
    .locals 1

    .line 696
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mUnderlineHeight:F

    return v0
.end method

.method public hideMsg(I)V
    .locals 1

    .line 825
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTabCount:I

    if-lt p1, v0, :cond_0

    add-int/lit8 p1, v0, -0x1

    .line 829
    :cond_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    .line 830
    sget v0, Lcom/tamsiree/rxui/R$id;->rtv_msg_tip:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;

    if-eqz p1, :cond_1

    const/16 v0, 0x8

    .line 832
    invoke-virtual {p1, v0}, Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;->setVisibility(I)V

    :cond_1
    return-void
.end method

.method public isTabSpaceEqual()Z
    .locals 1

    .line 617
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTabSpaceEqual:Z

    return v0
.end method

.method public isTextAllCaps()Z
    .locals 1

    .line 770
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTextAllCaps:Z

    return v0
.end method

.method public notifyDataSetChanged()V
    .locals 4

    .line 249
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 250
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTitles:Ljava/util/ArrayList;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v0}, Landroidx/viewpager/widget/ViewPager;->getAdapter()Landroidx/viewpager/widget/PagerAdapter;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/viewpager/widget/PagerAdapter;->getCount()I

    move-result v0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    :goto_0
    iput v0, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTabCount:I

    const/4 v0, 0x0

    .line 252
    :goto_1
    iget v1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTabCount:I

    if-ge v0, v1, :cond_2

    .line 253
    iget-object v1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mContext:Landroid/content/Context;

    sget v2, Lcom/tamsiree/rxui/R$layout;->layout_tab:I

    const/4 v3, 0x0

    invoke-static {v1, v2, v3}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    .line 254
    iget-object v2, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTitles:Ljava/util/ArrayList;

    if-nez v2, :cond_1

    iget-object v2, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v2}, Landroidx/viewpager/widget/ViewPager;->getAdapter()Landroidx/viewpager/widget/PagerAdapter;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroidx/viewpager/widget/PagerAdapter;->getPageTitle(I)Ljava/lang/CharSequence;

    move-result-object v2

    goto :goto_2

    :cond_1
    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    .line 255
    :goto_2
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v0, v2, v1}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->addTab(ILjava/lang/String;Landroid/view/View;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 258
    :cond_2
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->updateTabStyles()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 11

    .line 464
    invoke-super/range {p0 .. p1}, Landroid/widget/HorizontalScrollView;->onDraw(Landroid/graphics/Canvas;)V

    .line 466
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->isInEditMode()Z

    move-result v0

    if-nez v0, :cond_a

    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTabCount:I

    if-gtz v0, :cond_0

    goto/16 :goto_3

    .line 470
    :cond_0
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->getHeight()I

    move-result v6

    .line 471
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->getPaddingLeft()I

    move-result v7

    .line 473
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mDividerWidth:F

    const/4 v8, 0x0

    cmpl-float v1, v0, v8

    const/4 v9, 0x1

    if-lez v1, :cond_1

    .line 474
    iget-object v1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mDividerPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 475
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mDividerPaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mDividerColor:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    const/4 v0, 0x0

    move v10, v0

    .line 476
    :goto_0
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTabCount:I

    sub-int/2addr v0, v9

    if-ge v10, v0, :cond_1

    .line 477
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v10}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 478
    invoke-virtual {v0}, Landroid/view/View;->getRight()I

    move-result v1

    add-int/2addr v1, v7

    int-to-float v1, v1

    iget v2, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mDividerPadding:F

    invoke-virtual {v0}, Landroid/view/View;->getRight()I

    move-result v0

    add-int/2addr v0, v7

    int-to-float v3, v0

    int-to-float v0, v6

    iget v4, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mDividerPadding:F

    sub-float v4, v0, v4

    iget-object v5, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mDividerPaint:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-int/lit8 v10, v10, 0x1

    goto :goto_0

    .line 483
    :cond_1
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mUnderlineHeight:F

    cmpl-float v0, v0, v8

    const/16 v10, 0x50

    if-lez v0, :cond_3

    .line 484
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mRectPaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mUnderlineColor:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 485
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mUnderlineGravity:I

    if-ne v0, v10, :cond_2

    int-to-float v1, v7

    int-to-float v4, v6

    .line 486
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mUnderlineHeight:F

    sub-float v2, v4, v0

    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getWidth()I

    move-result v0

    add-int/2addr v0, v7

    int-to-float v3, v0

    iget-object v5, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mRectPaint:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    goto :goto_1

    :cond_2
    int-to-float v1, v7

    .line 488
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getWidth()I

    move-result v0

    add-int/2addr v0, v7

    int-to-float v3, v0

    iget v4, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mUnderlineHeight:F

    iget-object v5, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mRectPaint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 494
    :cond_3
    :goto_1
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->calcIndicatorRect()V

    .line 495
    iget v1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorStyle:I

    const/4 v2, 0x2

    if-ne v1, v9, :cond_4

    .line 496
    iget v1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorHeight:F

    cmpl-float v1, v1, v8

    if-lez v1, :cond_a

    .line 497
    iget-object v1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTrianglePaint:Landroid/graphics/Paint;

    iget v3, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorColor:I

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 498
    iget-object v1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTrianglePath:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    .line 499
    iget-object v1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTrianglePath:Landroid/graphics/Path;

    iget-object v3, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorRect:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->left:I

    add-int/2addr v3, v7

    int-to-float v3, v3

    int-to-float v4, v6

    invoke-virtual {v1, v3, v4}, Landroid/graphics/Path;->moveTo(FF)V

    .line 500
    iget-object v1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTrianglePath:Landroid/graphics/Path;

    iget-object v3, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorRect:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->left:I

    div-int/2addr v3, v2

    add-int/2addr v3, v7

    iget-object v5, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorRect:Landroid/graphics/Rect;

    iget v5, v5, Landroid/graphics/Rect;->right:I

    div-int/2addr v5, v2

    add-int/2addr v3, v5

    int-to-float v2, v3

    iget v3, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorHeight:F

    sub-float v3, v4, v3

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 501
    iget-object v1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTrianglePath:Landroid/graphics/Path;

    iget-object v2, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorRect:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->right:I

    add-int/2addr v7, v2

    int-to-float v2, v7

    invoke-virtual {v1, v2, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 502
    iget-object v1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTrianglePath:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    .line 503
    iget-object v1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTrianglePath:Landroid/graphics/Path;

    iget-object v2, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTrianglePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    return-void

    :cond_4
    if-ne v1, v2, :cond_8

    .line 506
    iget v1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorHeight:F

    cmpg-float v1, v1, v8

    if-gez v1, :cond_5

    int-to-float v1, v6

    .line 507
    iget v2, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorMarginTop:F

    sub-float/2addr v1, v2

    iget v2, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorMarginBottom:F

    sub-float/2addr v1, v2

    iput v1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorHeight:F

    .line 512
    :cond_5
    iget v1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorHeight:F

    cmpl-float v2, v1, v8

    if-lez v2, :cond_a

    .line 513
    iget v2, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorCornerRadius:F

    cmpg-float v3, v2, v8

    const/high16 v4, 0x40000000    # 2.0f

    if-ltz v3, :cond_6

    div-float v3, v1, v4

    cmpl-float v2, v2, v3

    if-lez v2, :cond_7

    :cond_6
    div-float/2addr v1, v4

    .line 514
    iput v1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorCornerRadius:F

    .line 517
    :cond_7
    iget-object v1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorDrawable:Landroid/graphics/drawable/GradientDrawable;

    iget v2, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorColor:I

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 518
    iget-object v1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorDrawable:Landroid/graphics/drawable/GradientDrawable;

    iget v2, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorMarginLeft:F

    float-to-int v2, v2

    add-int/2addr v2, v7

    iget-object v3, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorRect:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->left:I

    add-int/2addr v2, v3

    iget v3, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorMarginTop:F

    float-to-int v3, v3

    iget-object v4, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorRect:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->right:I

    add-int/2addr v7, v4

    int-to-float v4, v7

    iget v5, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorMarginRight:F

    sub-float/2addr v4, v5

    float-to-int v4, v4

    iget v5, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorMarginTop:F

    iget v6, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorHeight:F

    add-float/2addr v5, v6

    float-to-int v5, v5

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setBounds(IIII)V

    .line 521
    iget-object v1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorDrawable:Landroid/graphics/drawable/GradientDrawable;

    iget v2, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorCornerRadius:F

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 522
    iget-object v1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorDrawable:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v1, p1}, Landroid/graphics/drawable/GradientDrawable;->draw(Landroid/graphics/Canvas;)V

    return-void

    .line 530
    :cond_8
    iget v1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorHeight:F

    cmpl-float v1, v1, v8

    if-lez v1, :cond_a

    .line 531
    iget-object v1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorDrawable:Landroid/graphics/drawable/GradientDrawable;

    iget v2, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorColor:I

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 533
    iget v1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorGravity:I

    if-ne v1, v10, :cond_9

    .line 534
    iget-object v1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorDrawable:Landroid/graphics/drawable/GradientDrawable;

    iget v2, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorMarginLeft:F

    float-to-int v2, v2

    add-int/2addr v2, v7

    iget-object v3, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorRect:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->left:I

    add-int/2addr v2, v3

    iget v3, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorHeight:F

    float-to-int v3, v3

    sub-int v3, v6, v3

    iget v4, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorMarginBottom:F

    float-to-int v4, v4

    sub-int/2addr v3, v4

    iget-object v4, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorRect:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->right:I

    add-int/2addr v7, v4

    iget v4, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorMarginRight:F

    float-to-int v4, v4

    sub-int/2addr v7, v4

    iget v4, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorMarginBottom:F

    float-to-int v4, v4

    sub-int/2addr v6, v4

    invoke-virtual {v1, v2, v3, v7, v6}, Landroid/graphics/drawable/GradientDrawable;->setBounds(IIII)V

    goto :goto_2

    .line 539
    :cond_9
    iget-object v1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorDrawable:Landroid/graphics/drawable/GradientDrawable;

    iget v2, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorMarginLeft:F

    float-to-int v2, v2

    add-int/2addr v2, v7

    iget-object v3, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorRect:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->left:I

    add-int/2addr v2, v3

    iget v3, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorMarginTop:F

    float-to-int v3, v3

    iget-object v4, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorRect:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->right:I

    add-int/2addr v7, v4

    iget v4, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorMarginRight:F

    float-to-int v4, v4

    sub-int/2addr v7, v4

    iget v4, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorHeight:F

    float-to-int v4, v4

    iget v5, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorMarginTop:F

    float-to-int v5, v5

    add-int/2addr v4, v5

    invoke-virtual {v1, v2, v3, v7, v4}, Landroid/graphics/drawable/GradientDrawable;->setBounds(IIII)V

    .line 544
    :goto_2
    iget-object v1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorDrawable:Landroid/graphics/drawable/GradientDrawable;

    iget v2, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorCornerRadius:F

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 545
    iget-object v1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorDrawable:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v1, p1}, Landroid/graphics/drawable/GradientDrawable;->draw(Landroid/graphics/Canvas;)V

    :cond_a
    :goto_3
    return-void
.end method

.method public onPageScrollStateChanged(I)V
    .locals 0

    return-void
.end method

.method public onPageScrolled(IFI)V
    .locals 0

    .line 346
    iput p1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mCurrentTab:I

    .line 347
    iput p2, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mCurrentPositionOffset:F

    .line 348
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->scrollToCurrentTab()V

    .line 349
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->invalidate()V

    return-void
.end method

.method public onPageSelected(I)V
    .locals 0

    .line 354
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->updateTabSelection(I)V

    return-void
.end method

.method protected onRestoreInstanceState(Landroid/os/Parcelable;)V
    .locals 1

    .line 883
    instance-of v0, p1, Landroid/os/Bundle;

    if-eqz v0, :cond_0

    .line 884
    check-cast p1, Landroid/os/Bundle;

    .line 885
    const-string v0, "mCurrentTab"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mCurrentTab:I

    .line 886
    const-string v0, "instanceState"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    .line 887
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mCurrentTab:I

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    if-lez v0, :cond_0

    .line 888
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mCurrentTab:I

    invoke-direct {p0, v0}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->updateTabSelection(I)V

    .line 889
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->scrollToCurrentTab()V

    .line 892
    :cond_0
    invoke-super {p0, p1}, Landroid/widget/HorizontalScrollView;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    return-void
.end method

.method protected onSaveInstanceState()Landroid/os/Parcelable;
    .locals 3

    .line 875
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 876
    const-string v1, "instanceState"

    invoke-super {p0}, Landroid/widget/HorizontalScrollView;->onSaveInstanceState()Landroid/os/Parcelable;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 877
    const-string v1, "mCurrentTab"

    iget v2, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mCurrentTab:I

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    return-object v0
.end method

.method public setCurrentTab(I)V
    .locals 1

    .line 593
    iput p1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mCurrentTab:I

    .line 594
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v0, p1}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V

    return-void
.end method

.method public setCurrentTab(IZ)V
    .locals 1

    .line 551
    iput p1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mCurrentTab:I

    .line 552
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v0, p1, p2}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(IZ)V

    return-void
.end method

.method public setDividerColor(I)V
    .locals 0

    .line 709
    iput p1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mDividerColor:I

    .line 710
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->invalidate()V

    return-void
.end method

.method public setDividerPadding(F)V
    .locals 0

    .line 727
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->dp2px(F)I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mDividerPadding:F

    .line 728
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->invalidate()V

    return-void
.end method

.method public setDividerWidth(F)V
    .locals 0

    .line 718
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->dp2px(F)I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mDividerWidth:F

    .line 719
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->invalidate()V

    return-void
.end method

.method public setIndicatorColor(I)V
    .locals 0

    .line 639
    iput p1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorColor:I

    .line 640
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->invalidate()V

    return-void
.end method

.method public setIndicatorCornerRadius(F)V
    .locals 0

    .line 666
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->dp2px(F)I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorCornerRadius:F

    .line 667
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->invalidate()V

    return-void
.end method

.method public setIndicatorGravity(I)V
    .locals 0

    .line 556
    iput p1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorGravity:I

    .line 557
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->invalidate()V

    return-void
.end method

.method public setIndicatorHeight(F)V
    .locals 0

    .line 648
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->dp2px(F)I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorHeight:F

    .line 649
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->invalidate()V

    return-void
.end method

.method public setIndicatorMargin(FFFF)V
    .locals 0

    .line 562
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->dp2px(F)I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorMarginLeft:F

    .line 563
    invoke-virtual {p0, p2}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->dp2px(F)I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorMarginTop:F

    .line 564
    invoke-virtual {p0, p3}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->dp2px(F)I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorMarginRight:F

    .line 565
    invoke-virtual {p0, p4}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->dp2px(F)I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorMarginBottom:F

    .line 566
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->invalidate()V

    return-void
.end method

.method public setIndicatorStyle(I)V
    .locals 0

    .line 603
    iput p1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorStyle:I

    .line 604
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->invalidate()V

    return-void
.end method

.method public setIndicatorWidth(F)V
    .locals 0

    .line 657
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->dp2px(F)I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorWidth:F

    .line 658
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->invalidate()V

    return-void
.end method

.method public setIndicatorWidthEqualTitle(Z)V
    .locals 0

    .line 570
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mIndicatorWidthEqualTitle:Z

    .line 571
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->invalidate()V

    return-void
.end method

.method public setMsgMargin(IFF)V
    .locals 5

    .line 840
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTabCount:I

    if-lt p1, v0, :cond_0

    add-int/lit8 p1, v0, -0x1

    .line 843
    :cond_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    .line 844
    sget v0, Lcom/tamsiree/rxui/R$id;->rtv_msg_tip:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;

    if-eqz v0, :cond_3

    .line 846
    sget v1, Lcom/tamsiree/rxui/R$id;->tv_tab_title:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 847
    iget-object v1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTextPaint:Landroid/graphics/Paint;

    iget v2, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTextsize:F

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 848
    iget-object v1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTextPaint:Landroid/graphics/Paint;

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result p1

    .line 849
    iget-object v1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTextPaint:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/Paint;->descent()F

    move-result v1

    iget-object v2, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTextPaint:Landroid/graphics/Paint;

    invoke-virtual {v2}, Landroid/graphics/Paint;->ascent()F

    move-result v2

    sub-float/2addr v1, v2

    .line 850
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 851
    iget v3, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTabWidth:F

    const/4 v4, 0x0

    cmpl-float v4, v3, v4

    if-ltz v4, :cond_1

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    div-float/2addr p1, v4

    goto :goto_0

    :cond_1
    iget v3, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTabPadding:F

    :goto_0
    add-float/2addr v3, p1

    invoke-virtual {p0, p2}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->dp2px(F)I

    move-result p1

    int-to-float p1, p1

    add-float/2addr v3, p1

    float-to-int p1, v3

    iput p1, v2, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 852
    iget p1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mHeight:I

    if-lez p1, :cond_2

    int-to-float p1, p1

    sub-float/2addr p1, v1

    float-to-int p1, p1

    div-int/lit8 p1, p1, 0x2

    invoke-virtual {p0, p3}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->dp2px(F)I

    move-result p2

    sub-int/2addr p1, p2

    goto :goto_1

    :cond_2
    const/4 p1, 0x0

    :goto_1
    iput p1, v2, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 853
    invoke-virtual {v0, v2}, Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_3
    return-void
.end method

.method public setOnTabSelectListener(Lcom/tamsiree/rxui/view/tablayout/listener/OnTabSelectListener;)V
    .locals 0

    .line 870
    iput-object p1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mListener:Lcom/tamsiree/rxui/view/tablayout/listener/OnTabSelectListener;

    return-void
.end method

.method public setSnapOnTabClick(Z)V
    .locals 0

    .line 580
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mSnapOnTabClick:Z

    return-void
.end method

.method public setTabPadding(F)V
    .locals 0

    .line 612
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->dp2px(F)I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTabPadding:F

    .line 613
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->updateTabStyles()V

    return-void
.end method

.method public setTabSpaceEqual(Z)V
    .locals 0

    .line 621
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTabSpaceEqual:Z

    .line 622
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->updateTabStyles()V

    return-void
.end method

.method public setTabWidth(F)V
    .locals 0

    .line 630
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->dp2px(F)I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTabWidth:F

    .line 631
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->updateTabStyles()V

    return-void
.end method

.method public setTextAllCaps(Z)V
    .locals 0

    .line 774
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTextAllCaps:Z

    .line 775
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->updateTabStyles()V

    return-void
.end method

.method public setTextBold(I)V
    .locals 0

    .line 763
    iput p1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTextBold:I

    .line 764
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->updateTabStyles()V

    return-void
.end method

.method public setTextSelectColor(I)V
    .locals 0

    .line 745
    iput p1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTextSelectColor:I

    .line 746
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->updateTabStyles()V

    return-void
.end method

.method public setTextUnselectColor(I)V
    .locals 0

    .line 754
    iput p1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTextUnselectColor:I

    .line 755
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->updateTabStyles()V

    return-void
.end method

.method public setTextsize(F)V
    .locals 0

    .line 736
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->sp2px(F)I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTextsize:F

    .line 737
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->updateTabStyles()V

    return-void
.end method

.method public setUnderlineColor(I)V
    .locals 0

    .line 691
    iput p1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mUnderlineColor:I

    .line 692
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->invalidate()V

    return-void
.end method

.method public setUnderlineGravity(I)V
    .locals 0

    .line 575
    iput p1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mUnderlineGravity:I

    .line 576
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->invalidate()V

    return-void
.end method

.method public setUnderlineHeight(F)V
    .locals 0

    .line 700
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->dp2px(F)I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mUnderlineHeight:F

    .line 701
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->invalidate()V

    return-void
.end method

.method public setViewPager(Landroidx/viewpager/widget/ViewPager;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 189
    invoke-virtual {p1}, Landroidx/viewpager/widget/ViewPager;->getAdapter()Landroidx/viewpager/widget/PagerAdapter;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 193
    iput-object p1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    .line 195
    invoke-virtual {p1, p0}, Landroidx/viewpager/widget/ViewPager;->removeOnPageChangeListener(Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;)V

    .line 196
    iget-object p1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {p1, p0}, Landroidx/viewpager/widget/ViewPager;->addOnPageChangeListener(Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;)V

    .line 197
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->notifyDataSetChanged()V

    return-void

    .line 190
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "ViewPager or ViewPager adapter can not be NULL !"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setViewPager(Landroidx/viewpager/widget/ViewPager;[Ljava/lang/String;)V
    .locals 2

    if-eqz p1, :cond_2

    .line 204
    invoke-virtual {p1}, Landroidx/viewpager/widget/ViewPager;->getAdapter()Landroidx/viewpager/widget/PagerAdapter;

    move-result-object v0

    if-eqz v0, :cond_2

    if-eqz p2, :cond_1

    .line 208
    array-length v0, p2

    if-eqz v0, :cond_1

    .line 212
    array-length v0, p2

    invoke-virtual {p1}, Landroidx/viewpager/widget/ViewPager;->getAdapter()Landroidx/viewpager/widget/PagerAdapter;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/viewpager/widget/PagerAdapter;->getCount()I

    move-result v1

    if-ne v0, v1, :cond_0

    .line 216
    iput-object p1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    .line 217
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTitles:Ljava/util/ArrayList;

    .line 218
    invoke-static {p1, p2}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    .line 220
    iget-object p1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {p1, p0}, Landroidx/viewpager/widget/ViewPager;->removeOnPageChangeListener(Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;)V

    .line 221
    iget-object p1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {p1, p0}, Landroidx/viewpager/widget/ViewPager;->addOnPageChangeListener(Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;)V

    .line 222
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->notifyDataSetChanged()V

    return-void

    .line 213
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Titles length must be the same as the page count !"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 209
    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Titles can not be EMPTY !"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 205
    :cond_2
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "ViewPager or ViewPager adapter can not be NULL !"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setViewPager(Landroidx/viewpager/widget/ViewPager;[Ljava/lang/String;Landroidx/fragment/app/FragmentActivity;Ljava/util/ArrayList;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/viewpager/widget/ViewPager;",
            "[",
            "Ljava/lang/String;",
            "Landroidx/fragment/app/FragmentActivity;",
            "Ljava/util/ArrayList<",
            "Landroidx/fragment/app/Fragment;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_1

    if-eqz p2, :cond_0

    .line 233
    array-length v0, p2

    if-eqz v0, :cond_0

    .line 237
    iput-object p1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    .line 238
    new-instance v0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout$InnerPagerAdapter;

    invoke-virtual {p3}, Landroidx/fragment/app/FragmentActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p3

    invoke-direct {v0, p0, p3, p4, p2}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout$InnerPagerAdapter;-><init>(Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;Landroidx/fragment/app/FragmentManager;Ljava/util/ArrayList;[Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Landroidx/viewpager/widget/ViewPager;->setAdapter(Landroidx/viewpager/widget/PagerAdapter;)V

    .line 240
    iget-object p1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {p1, p0}, Landroidx/viewpager/widget/ViewPager;->removeOnPageChangeListener(Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;)V

    .line 241
    iget-object p1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {p1, p0}, Landroidx/viewpager/widget/ViewPager;->addOnPageChangeListener(Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;)V

    .line 242
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->notifyDataSetChanged()V

    return-void

    .line 234
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Titles can not be EMPTY !"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 230
    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "ViewPager can not be NULL !"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public showDot(I)V
    .locals 1

    .line 815
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTabCount:I

    if-lt p1, v0, :cond_0

    add-int/lit8 p1, v0, -0x1

    :cond_0
    const/4 v0, 0x0

    .line 818
    invoke-virtual {p0, p1, v0}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->showMsg(II)V

    return-void
.end method

.method public showMsg(II)V
    .locals 3

    .line 791
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTabCount:I

    const/4 v1, 0x1

    if-lt p1, v0, :cond_0

    add-int/lit8 p1, v0, -0x1

    .line 795
    :cond_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 796
    sget v2, Lcom/tamsiree/rxui/R$id;->rtv_msg_tip:I

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;

    if-eqz v0, :cond_2

    .line 798
    invoke-static {v0, p2}, Lcom/tamsiree/rxui/view/tablayout/tool/TLayoutMsgTool;->show(Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;I)V

    .line 800
    iget-object p2, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mInitSetMap:Landroid/util/SparseArray;

    invoke-virtual {p2, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p2

    if-eqz p2, :cond_1

    iget-object p2, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mInitSetMap:Landroid/util/SparseArray;

    invoke-virtual {p2, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    if-eqz p2, :cond_1

    goto :goto_0

    :cond_1
    const/high16 p2, 0x40800000    # 4.0f

    const/high16 v0, 0x40000000    # 2.0f

    .line 804
    invoke-virtual {p0, p1, p2, v0}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->setMsgMargin(IFF)V

    .line 805
    iget-object p2, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mInitSetMap:Landroid/util/SparseArray;

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {p2, p1, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    :cond_2
    :goto_0
    return-void
.end method

.method protected sp2px(F)I
    .locals 1

    .line 901
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->scaledDensity:F

    mul-float/2addr p1, v0

    const/high16 v0, 0x3f000000    # 0.5f

    add-float/2addr p1, v0

    float-to-int p1, p1

    return p1
.end method
