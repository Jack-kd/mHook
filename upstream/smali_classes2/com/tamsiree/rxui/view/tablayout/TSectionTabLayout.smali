.class public Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;
.super Landroid/widget/FrameLayout;
.source "TSectionTabLayout.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout$PointEvaluator;,
        Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout$IndicatorPoint;
    }
.end annotation


# static fields
.field private static final TEXT_BOLD_BOTH:I = 0x2

.field private static final TEXT_BOLD_NONE:I = 0x0

.field private static final TEXT_BOLD_WHEN_SELECT:I = 0x1


# instance fields
.field private mBarColor:I

.field private mBarStrokeColor:I

.field private mBarStrokeWidth:F

.field private mContext:Landroid/content/Context;

.field private mCurrentP:Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout$IndicatorPoint;

.field private mCurrentTab:I

.field private mDividerColor:I

.field private mDividerPadding:F

.field private mDividerPaint:Landroid/graphics/Paint;

.field private mDividerWidth:F

.field private mHeight:I

.field private mIndicatorAnimDuration:J

.field private mIndicatorAnimEnable:Z

.field private mIndicatorBounceEnable:Z

.field private mIndicatorColor:I

.field private mIndicatorCornerRadius:F

.field private mIndicatorDrawable:Landroid/graphics/drawable/GradientDrawable;

.field private mIndicatorHeight:F

.field private mIndicatorMarginBottom:F

.field private mIndicatorMarginLeft:F

.field private mIndicatorMarginRight:F

.field private mIndicatorMarginTop:F

.field private mIndicatorRect:Landroid/graphics/Rect;

.field private mInitSetMap:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private mInterpolator:Landroid/view/animation/OvershootInterpolator;

.field private mIsFirstDraw:Z

.field private mLastP:Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout$IndicatorPoint;

.field private mLastTab:I

.field private mListener:Lcom/tamsiree/rxui/view/tablayout/listener/OnTabSelectListener;

.field private mRadiusArr:[F

.field private mRectDrawable:Landroid/graphics/drawable/GradientDrawable;

.field private mTFragmentManager1:Lcom/tamsiree/rxui/fragment/TFragmentManager;

.field private mTabCount:I

.field private mTabPadding:F

.field private mTabSpaceEqual:Z

.field private mTabWidth:F

.field private mTabsContainer:Landroid/widget/LinearLayout;

.field private mTextAllCaps:Z

.field private mTextBold:I

.field private mTextPaint:Landroid/graphics/Paint;

.field private mTextSelectColor:I

.field private mTextUnselectColor:I

.field private mTextsize:F

.field private mTitles:[Ljava/lang/String;

.field private mValueAnimator:Landroid/animation/ValueAnimator;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 106
    invoke-direct {p0, p1, v0, v1}, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 110
    invoke-direct {p0, p1, p2, v0}, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 2

    .line 114
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 50
    new-instance p3, Landroid/graphics/Rect;

    invoke-direct {p3}, Landroid/graphics/Rect;-><init>()V

    iput-object p3, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mIndicatorRect:Landroid/graphics/Rect;

    .line 51
    new-instance p3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    iput-object p3, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mIndicatorDrawable:Landroid/graphics/drawable/GradientDrawable;

    .line 52
    new-instance p3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    iput-object p3, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mRectDrawable:Landroid/graphics/drawable/GradientDrawable;

    .line 53
    new-instance p3, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p3, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p3, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mDividerPaint:Landroid/graphics/Paint;

    .line 92
    new-instance p3, Landroid/view/animation/OvershootInterpolator;

    const v1, 0x3f4ccccd    # 0.8f

    invoke-direct {p3, v1}, Landroid/view/animation/OvershootInterpolator;-><init>(F)V

    iput-object p3, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mInterpolator:Landroid/view/animation/OvershootInterpolator;

    const/16 p3, 0x8

    .line 95
    new-array p3, p3, [F

    iput-object p3, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mRadiusArr:[F

    .line 96
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mIsFirstDraw:Z

    .line 99
    new-instance p3, Landroid/graphics/Paint;

    invoke-direct {p3, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p3, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mTextPaint:Landroid/graphics/Paint;

    .line 100
    new-instance p3, Landroid/util/SparseArray;

    invoke-direct {p3}, Landroid/util/SparseArray;-><init>()V

    iput-object p3, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mInitSetMap:Landroid/util/SparseArray;

    .line 102
    new-instance p3, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout$IndicatorPoint;

    invoke-direct {p3, p0}, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout$IndicatorPoint;-><init>(Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;)V

    iput-object p3, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mCurrentP:Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout$IndicatorPoint;

    .line 103
    new-instance p3, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout$IndicatorPoint;

    invoke-direct {p3, p0}, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout$IndicatorPoint;-><init>(Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;)V

    iput-object p3, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mLastP:Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout$IndicatorPoint;

    const/4 p3, 0x0

    .line 115
    invoke-virtual {p0, p3}, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->setWillNotDraw(Z)V

    .line 116
    invoke-virtual {p0, p3}, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->setClipChildren(Z)V

    .line 117
    invoke-virtual {p0, p3}, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->setClipToPadding(Z)V

    .line 119
    iput-object p1, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mContext:Landroid/content/Context;

    .line 120
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    .line 121
    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->addView(Landroid/view/View;)V

    .line 123
    invoke-direct {p0, p1, p2}, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->obtainAttributes(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 126
    const-string v0, "http://schemas.android.com/apk/res/android"

    const-string v1, "layout_height"

    invoke-interface {p2, v0, v1}, Landroid/util/AttributeSet;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 129
    const-string v1, "-1"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 130
    :cond_0
    const-string v1, "-2"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    const v0, 0x10100f5

    .line 132
    filled-new-array {v0}, [I

    move-result-object v0

    .line 133
    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    const/4 p2, -0x2

    .line 134
    invoke-virtual {p1, p3, p2}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mHeight:I

    .line 135
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 138
    :goto_0
    new-instance p1, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout$PointEvaluator;

    invoke-direct {p1, p0}, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout$PointEvaluator;-><init>(Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;)V

    iget-object p2, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mLastP:Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout$IndicatorPoint;

    iget-object p3, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mCurrentP:Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout$IndicatorPoint;

    filled-new-array {p2, p3}, [Ljava/lang/Object;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/animation/ValueAnimator;->ofObject(Landroid/animation/TypeEvaluator;[Ljava/lang/Object;)Landroid/animation/ValueAnimator;

    move-result-object p1

    iput-object p1, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mValueAnimator:Landroid/animation/ValueAnimator;

    .line 139
    invoke-virtual {p1, p0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    return-void
.end method

.method static synthetic access$000(Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;)I
    .locals 0

    .line 34
    iget p0, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mCurrentTab:I

    return p0
.end method

.method static synthetic access$100(Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;)Lcom/tamsiree/rxui/view/tablayout/listener/OnTabSelectListener;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mListener:Lcom/tamsiree/rxui/view/tablayout/listener/OnTabSelectListener;

    return-object p0
.end method

.method private addTab(ILandroid/view/View;)V
    .locals 4

    .line 215
    sget v0, Lcom/tamsiree/rxui/R$id;->tv_tab_title:I

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 216
    iget-object v1, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mTitles:[Ljava/lang/String;

    aget-object v1, v1, p1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 218
    new-instance v0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout$1;

    invoke-direct {v0, p0}, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout$1;-><init>(Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;)V

    invoke-virtual {p2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 236
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mTabSpaceEqual:Z

    const/4 v1, -0x1

    if-eqz v0, :cond_0

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v0, v2, v1, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    goto :goto_0

    :cond_0
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v0, v2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 239
    :goto_0
    iget v2, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mTabWidth:F

    const/4 v3, 0x0

    cmpl-float v2, v2, v3

    if-lez v2, :cond_1

    .line 240
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    iget v2, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mTabWidth:F

    float-to-int v2, v2

    invoke-direct {v0, v2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 242
    :cond_1
    iget-object v1, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v1, p2, p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private calcIndicatorRect()V
    .locals 11

    .line 305
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    iget v1, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mCurrentTab:I

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 306
    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v1

    int-to-float v1, v1

    .line 307
    invoke-virtual {v0}, Landroid/view/View;->getRight()I

    move-result v0

    int-to-float v0, v0

    .line 309
    iget-object v2, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mIndicatorRect:Landroid/graphics/Rect;

    float-to-int v1, v1

    iput v1, v2, Landroid/graphics/Rect;->left:I

    .line 310
    iget-object v1, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mIndicatorRect:Landroid/graphics/Rect;

    float-to-int v0, v0

    iput v0, v1, Landroid/graphics/Rect;->right:I

    .line 312
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mIndicatorAnimEnable:Z

    const/4 v1, 0x7

    const/4 v2, 0x6

    const/4 v3, 0x5

    const/4 v4, 0x4

    const/4 v5, 0x3

    const/4 v6, 0x2

    const/4 v7, 0x0

    const/4 v8, 0x1

    if-nez v0, :cond_2

    .line 313
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mCurrentTab:I

    const/4 v9, 0x0

    if-nez v0, :cond_0

    .line 315
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mRadiusArr:[F

    iget v10, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mIndicatorCornerRadius:F

    aput v10, v0, v7

    .line 316
    aput v10, v0, v8

    .line 317
    aput v9, v0, v6

    .line 318
    aput v9, v0, v5

    .line 319
    aput v9, v0, v4

    .line 320
    aput v9, v0, v3

    .line 321
    aput v10, v0, v2

    .line 322
    aput v10, v0, v1

    return-void

    .line 323
    :cond_0
    iget v10, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mTabCount:I

    sub-int/2addr v10, v8

    if-ne v0, v10, :cond_1

    .line 325
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mRadiusArr:[F

    aput v9, v0, v7

    .line 326
    aput v9, v0, v8

    .line 327
    iget v7, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mIndicatorCornerRadius:F

    aput v7, v0, v6

    .line 328
    aput v7, v0, v5

    .line 329
    aput v7, v0, v4

    .line 330
    aput v7, v0, v3

    .line 331
    aput v9, v0, v2

    .line 332
    aput v9, v0, v1

    return-void

    .line 335
    :cond_1
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mRadiusArr:[F

    aput v9, v0, v7

    .line 336
    aput v9, v0, v8

    .line 337
    aput v9, v0, v6

    .line 338
    aput v9, v0, v5

    .line 339
    aput v9, v0, v4

    .line 340
    aput v9, v0, v3

    .line 341
    aput v9, v0, v2

    .line 342
    aput v9, v0, v1

    return-void

    .line 346
    :cond_2
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mRadiusArr:[F

    iget v9, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mIndicatorCornerRadius:F

    aput v9, v0, v7

    .line 347
    aput v9, v0, v8

    .line 348
    aput v9, v0, v6

    .line 349
    aput v9, v0, v5

    .line 350
    aput v9, v0, v4

    .line 351
    aput v9, v0, v3

    .line 352
    aput v9, v0, v2

    .line 353
    aput v9, v0, v1

    return-void
.end method

.method private calcOffset()V
    .locals 4

    .line 278
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    iget v1, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mCurrentTab:I

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 279
    iget-object v1, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mCurrentP:Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout$IndicatorPoint;

    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v2

    int-to-float v2, v2

    iput v2, v1, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout$IndicatorPoint;->left:F

    .line 280
    iget-object v1, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mCurrentP:Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout$IndicatorPoint;

    invoke-virtual {v0}, Landroid/view/View;->getRight()I

    move-result v0

    int-to-float v0, v0

    iput v0, v1, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout$IndicatorPoint;->right:F

    .line 282
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    iget v1, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mLastTab:I

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 283
    iget-object v1, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mLastP:Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout$IndicatorPoint;

    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v2

    int-to-float v2, v2

    iput v2, v1, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout$IndicatorPoint;->left:F

    .line 284
    iget-object v1, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mLastP:Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout$IndicatorPoint;

    invoke-virtual {v0}, Landroid/view/View;->getRight()I

    move-result v0

    int-to-float v0, v0

    iput v0, v1, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout$IndicatorPoint;->right:F

    .line 288
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mLastP:Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout$IndicatorPoint;

    iget v0, v0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout$IndicatorPoint;->left:F

    iget-object v1, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mCurrentP:Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout$IndicatorPoint;

    iget v1, v1, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout$IndicatorPoint;->left:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mLastP:Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout$IndicatorPoint;

    iget v0, v0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout$IndicatorPoint;->right:F

    iget-object v1, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mCurrentP:Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout$IndicatorPoint;

    iget v1, v1, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout$IndicatorPoint;->right:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_0

    .line 289
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->invalidate()V

    return-void

    .line 291
    :cond_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mValueAnimator:Landroid/animation/ValueAnimator;

    iget-object v1, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mLastP:Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout$IndicatorPoint;

    iget-object v2, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mCurrentP:Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout$IndicatorPoint;

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setObjectValues([Ljava/lang/Object;)V

    .line 292
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mIndicatorBounceEnable:Z

    if-eqz v0, :cond_1

    .line 293
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mValueAnimator:Landroid/animation/ValueAnimator;

    iget-object v1, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mInterpolator:Landroid/view/animation/OvershootInterpolator;

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 296
    :cond_1
    iget-wide v0, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mIndicatorAnimDuration:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-gez v0, :cond_3

    .line 297
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mIndicatorBounceEnable:Z

    if-eqz v0, :cond_2

    const-wide/16 v0, 0x1f4

    goto :goto_0

    :cond_2
    const-wide/16 v0, 0xfa

    :goto_0
    iput-wide v0, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mIndicatorAnimDuration:J

    .line 299
    :cond_3
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mValueAnimator:Landroid/animation/ValueAnimator;

    iget-wide v1, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mIndicatorAnimDuration:J

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 300
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mValueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method

.method private obtainAttributes(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 6

    .line 143
    sget-object v0, Lcom/tamsiree/rxui/R$styleable;->TSectionTabLayout:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 145
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TSectionTabLayout_indicator_color:I

    const-string v0, "#222831"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mIndicatorColor:I

    .line 146
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TSectionTabLayout_indicator_height:I

    const/high16 v0, -0x40800000    # -1.0f

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mIndicatorHeight:F

    .line 147
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TSectionTabLayout_indicator_corner_radius:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mIndicatorCornerRadius:F

    .line 148
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TSectionTabLayout_indicator_margin_left:I

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->dp2px(F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {p1, p2, v2}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mIndicatorMarginLeft:F

    .line 149
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TSectionTabLayout_indicator_margin_top:I

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mIndicatorMarginTop:F

    .line 150
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TSectionTabLayout_indicator_margin_right:I

    invoke-virtual {p0, v1}, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->dp2px(F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {p1, p2, v2}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mIndicatorMarginRight:F

    .line 151
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TSectionTabLayout_indicator_margin_bottom:I

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mIndicatorMarginBottom:F

    .line 152
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TSectionTabLayout_indicator_anim_enable:I

    const/4 v2, 0x0

    invoke-virtual {p1, p2, v2}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    iput-boolean p2, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mIndicatorAnimEnable:Z

    .line 153
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TSectionTabLayout_indicator_bounce_enable:I

    const/4 v3, 0x1

    invoke-virtual {p1, p2, v3}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    iput-boolean p2, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mIndicatorBounceEnable:Z

    .line 154
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TSectionTabLayout_indicator_anim_duration:I

    const/4 v4, -0x1

    invoke-virtual {p1, p2, v4}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    int-to-long v4, p2

    iput-wide v4, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mIndicatorAnimDuration:J

    .line 156
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TSectionTabLayout_divider_color:I

    iget v4, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mIndicatorColor:I

    invoke-virtual {p1, p2, v4}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mDividerColor:I

    .line 157
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TSectionTabLayout_divider_width:I

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual {p0, v4}, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->dp2px(F)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {p1, p2, v5}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mDividerWidth:F

    .line 158
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TSectionTabLayout_divider_padding:I

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mDividerPadding:F

    .line 160
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TSectionTabLayout_titlesize:I

    const/high16 v5, 0x41500000    # 13.0f

    invoke-virtual {p0, v5}, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->sp2px(F)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {p1, p2, v5}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mTextsize:F

    .line 161
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TSectionTabLayout_textSelectColor:I

    const-string v5, "#ffffff"

    invoke-static {v5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {p1, p2, v5}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mTextSelectColor:I

    .line 162
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TSectionTabLayout_textUnSelectColor:I

    iget v5, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mIndicatorColor:I

    invoke-virtual {p1, p2, v5}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mTextUnselectColor:I

    .line 163
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TSectionTabLayout_textBold:I

    invoke-virtual {p1, p2, v2}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mTextBold:I

    .line 164
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TSectionTabLayout_textAllCaps:I

    invoke-virtual {p1, p2, v2}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    iput-boolean p2, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mTextAllCaps:Z

    .line 166
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TSectionTabLayout_tab_space_equal:I

    invoke-virtual {p1, p2, v3}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    iput-boolean p2, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mTabSpaceEqual:Z

    .line 167
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TSectionTabLayout_tab_width:I

    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->dp2px(F)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mTabWidth:F

    .line 168
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TSectionTabLayout_tab_padding:I

    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mTabSpaceEqual:Z

    if-nez v0, :cond_1

    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mTabWidth:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    goto :goto_0

    :cond_0
    const/high16 v0, 0x41200000    # 10.0f

    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->dp2px(F)I

    move-result v0

    goto :goto_1

    :cond_1
    :goto_0
    invoke-virtual {p0, v1}, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->dp2px(F)I

    move-result v0

    :goto_1
    int-to-float v0, v0

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mTabPadding:F

    .line 170
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TSectionTabLayout_bar_color:I

    invoke-virtual {p1, p2, v2}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mBarColor:I

    .line 171
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TSectionTabLayout_bar_stroke_color:I

    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mIndicatorColor:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mBarStrokeColor:I

    .line 172
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TSectionTabLayout_bar_stroke_width:I

    invoke-virtual {p0, v4}, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->dp2px(F)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mBarStrokeWidth:F

    .line 174
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method

.method private updateTabSelection(I)V
    .locals 6

    const/4 v0, 0x0

    move v1, v0

    .line 266
    :goto_0
    iget v2, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mTabCount:I

    if-ge v1, v2, :cond_3

    .line 267
    iget-object v2, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    const/4 v3, 0x1

    if-ne v1, p1, :cond_0

    move v4, v3

    goto :goto_1

    :cond_0
    move v4, v0

    .line 269
    :goto_1
    sget v5, Lcom/tamsiree/rxui/R$id;->tv_tab_title:I

    invoke-virtual {v2, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    if-eqz v4, :cond_1

    .line 270
    iget v5, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mTextSelectColor:I

    goto :goto_2

    :cond_1
    iget v5, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mTextUnselectColor:I

    :goto_2
    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 271
    iget v5, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mTextBold:I

    if-ne v5, v3, :cond_2

    .line 272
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

    .line 246
    :goto_0
    iget v2, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mTabCount:I

    if-ge v1, v2, :cond_4

    .line 247
    iget-object v2, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 248
    iget v3, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mTabPadding:F

    float-to-int v4, v3

    float-to-int v3, v3

    invoke-virtual {v2, v4, v0, v3, v0}, Landroid/view/View;->setPadding(IIII)V

    .line 249
    sget v3, Lcom/tamsiree/rxui/R$id;->tv_tab_title:I

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 250
    iget v3, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mCurrentTab:I

    if-ne v1, v3, :cond_0

    iget v3, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mTextSelectColor:I

    goto :goto_1

    :cond_0
    iget v3, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mTextUnselectColor:I

    :goto_1
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 251
    iget v3, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mTextsize:F

    invoke-virtual {v2, v0, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 253
    iget-boolean v3, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mTextAllCaps:Z

    if-eqz v3, :cond_1

    .line 254
    invoke-virtual {v2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 257
    :cond_1
    iget v3, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mTextBold:I

    const/4 v4, 0x2

    if-ne v3, v4, :cond_2

    .line 258
    invoke-virtual {v2}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setFakeBoldText(Z)V

    goto :goto_2

    :cond_2
    if-nez v3, :cond_3

    .line 260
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
.method protected dp2px(F)I
    .locals 1

    .line 738
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mContext:Landroid/content/Context;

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

    .line 435
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mCurrentTab:I

    return v0
.end method

.method public getDividerColor()I
    .locals 1

    .line 548
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mDividerColor:I

    return v0
.end method

.method public getDividerPadding()F
    .locals 1

    .line 566
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mDividerPadding:F

    return v0
.end method

.method public getDividerWidth()F
    .locals 1

    .line 557
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mDividerWidth:F

    return v0
.end method

.method public getIndicatorAnimDuration()J
    .locals 2

    .line 524
    iget-wide v0, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mIndicatorAnimDuration:J

    return-wide v0
.end method

.method public getIndicatorColor()I
    .locals 1

    .line 481
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mIndicatorColor:I

    return v0
.end method

.method public getIndicatorCornerRadius()F
    .locals 1

    .line 499
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mIndicatorCornerRadius:F

    return v0
.end method

.method public getIndicatorHeight()F
    .locals 1

    .line 490
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mIndicatorHeight:F

    return v0
.end method

.method public getIndicatorMarginBottom()F
    .locals 1

    .line 520
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mIndicatorMarginBottom:F

    return v0
.end method

.method public getIndicatorMarginLeft()F
    .locals 1

    .line 508
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mIndicatorMarginLeft:F

    return v0
.end method

.method public getIndicatorMarginRight()F
    .locals 1

    .line 516
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mIndicatorMarginRight:F

    return v0
.end method

.method public getIndicatorMarginTop()F
    .locals 1

    .line 512
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mIndicatorMarginTop:F

    return v0
.end method

.method public getMsgView(I)Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;
    .locals 1

    .line 704
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mTabCount:I

    if-lt p1, v0, :cond_0

    add-int/lit8 p1, v0, -0x1

    .line 707
    :cond_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    .line 708
    sget v0, Lcom/tamsiree/rxui/R$id;->rtv_msg_tip:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;

    return-object p1
.end method

.method public getTabCount()I
    .locals 1

    .line 431
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mTabCount:I

    return v0
.end method

.method public getTabPadding()F
    .locals 1

    .line 454
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mTabPadding:F

    return v0
.end method

.method public getTabWidth()F
    .locals 1

    .line 472
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mTabWidth:F

    return v0
.end method

.method public getTextBold()I
    .locals 1

    .line 602
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mTextBold:I

    return v0
.end method

.method public getTextSelectColor()I
    .locals 1

    .line 584
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mTextSelectColor:I

    return v0
.end method

.method public getTextUnselectColor()I
    .locals 1

    .line 593
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mTextUnselectColor:I

    return v0
.end method

.method public getTextsize()F
    .locals 1

    .line 575
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mTextsize:F

    return v0
.end method

.method public getTitleView(I)Landroid/widget/TextView;
    .locals 1

    .line 620
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    .line 621
    sget v0, Lcom/tamsiree/rxui/R$id;->tv_tab_title:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    return-object p1
.end method

.method public hideMsg(I)V
    .locals 1

    .line 664
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mTabCount:I

    if-lt p1, v0, :cond_0

    add-int/lit8 p1, v0, -0x1

    .line 668
    :cond_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    .line 669
    sget v0, Lcom/tamsiree/rxui/R$id;->rtv_msg_tip:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;

    if-eqz p1, :cond_1

    const/16 v0, 0x8

    .line 671
    invoke-virtual {p1, v0}, Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;->setVisibility(I)V

    :cond_1
    return-void
.end method

.method public isIndicatorAnimEnable()Z
    .locals 1

    .line 532
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mIndicatorAnimEnable:Z

    return v0
.end method

.method public isIndicatorBounceEnable()Z
    .locals 1

    .line 540
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mIndicatorBounceEnable:Z

    return v0
.end method

.method public isTabSpaceEqual()Z
    .locals 1

    .line 463
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mTabSpaceEqual:Z

    return v0
.end method

.method public isTextAllCaps()Z
    .locals 1

    .line 611
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mTextAllCaps:Z

    return v0
.end method

.method public notifyDataSetChanged()V
    .locals 4

    .line 199
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 200
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mTitles:[Ljava/lang/String;

    array-length v0, v0

    iput v0, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mTabCount:I

    const/4 v0, 0x0

    .line 202
    :goto_0
    iget v1, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mTabCount:I

    if-ge v0, v1, :cond_0

    .line 203
    iget-object v1, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mContext:Landroid/content/Context;

    sget v2, Lcom/tamsiree/rxui/R$layout;->layout_tab_segment:I

    const/4 v3, 0x0

    invoke-static {v1, v2, v3}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    .line 204
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 205
    invoke-direct {p0, v0, v1}, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->addTab(ILandroid/view/View;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 208
    :cond_0
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->updateTabStyles()V

    return-void
.end method

.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 2

    .line 359
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout$IndicatorPoint;

    .line 360
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mIndicatorRect:Landroid/graphics/Rect;

    iget v1, p1, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout$IndicatorPoint;->left:F

    float-to-int v1, v1

    iput v1, v0, Landroid/graphics/Rect;->left:I

    .line 361
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mIndicatorRect:Landroid/graphics/Rect;

    iget p1, p1, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout$IndicatorPoint;->right:F

    float-to-int p1, p1

    iput p1, v0, Landroid/graphics/Rect;->right:I

    .line 362
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->invalidate()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 12

    .line 367
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->onDraw(Landroid/graphics/Canvas;)V

    .line 369
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->isInEditMode()Z

    move-result v0

    if-nez v0, :cond_7

    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mTabCount:I

    if-gtz v0, :cond_0

    goto/16 :goto_2

    .line 373
    :cond_0
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->getHeight()I

    move-result v0

    .line 374
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->getPaddingLeft()I

    move-result v1

    .line 376
    iget v2, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mIndicatorHeight:F

    const/4 v3, 0x0

    cmpg-float v2, v2, v3

    if-gez v2, :cond_1

    int-to-float v2, v0

    .line 377
    iget v4, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mIndicatorMarginTop:F

    sub-float/2addr v2, v4

    iget v4, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mIndicatorMarginBottom:F

    sub-float/2addr v2, v4

    iput v2, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mIndicatorHeight:F

    .line 380
    :cond_1
    iget v2, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mIndicatorCornerRadius:F

    cmpg-float v4, v2, v3

    const/high16 v5, 0x40000000    # 2.0f

    if-ltz v4, :cond_2

    iget v4, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mIndicatorHeight:F

    div-float/2addr v4, v5

    cmpl-float v2, v2, v4

    if-lez v2, :cond_3

    .line 381
    :cond_2
    iget v2, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mIndicatorHeight:F

    div-float/2addr v2, v5

    iput v2, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mIndicatorCornerRadius:F

    .line 385
    :cond_3
    iget-object v2, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mRectDrawable:Landroid/graphics/drawable/GradientDrawable;

    iget v4, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mBarColor:I

    invoke-virtual {v2, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 386
    iget-object v2, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mRectDrawable:Landroid/graphics/drawable/GradientDrawable;

    iget v4, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mBarStrokeWidth:F

    float-to-int v4, v4

    iget v5, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mBarStrokeColor:I

    invoke-virtual {v2, v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 387
    iget-object v2, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mRectDrawable:Landroid/graphics/drawable/GradientDrawable;

    iget v4, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mIndicatorCornerRadius:F

    invoke-virtual {v2, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 388
    iget-object v2, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mRectDrawable:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->getPaddingLeft()I

    move-result v4

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->getPaddingTop()I

    move-result v5

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->getWidth()I

    move-result v6

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->getPaddingRight()I

    move-result v7

    sub-int/2addr v6, v7

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->getHeight()I

    move-result v7

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->getPaddingBottom()I

    move-result v8

    sub-int/2addr v7, v8

    invoke-virtual {v2, v4, v5, v6, v7}, Landroid/graphics/drawable/GradientDrawable;->setBounds(IIII)V

    .line 389
    iget-object v2, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mRectDrawable:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v2, p1}, Landroid/graphics/drawable/GradientDrawable;->draw(Landroid/graphics/Canvas;)V

    .line 392
    iget-boolean v2, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mIndicatorAnimEnable:Z

    const/4 v4, 0x0

    if-nez v2, :cond_4

    iget v2, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mDividerWidth:F

    cmpl-float v3, v2, v3

    if-lez v3, :cond_4

    .line 393
    iget-object v3, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mDividerPaint:Landroid/graphics/Paint;

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 394
    iget-object v2, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mDividerPaint:Landroid/graphics/Paint;

    iget v3, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mDividerColor:I

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    move v2, v4

    .line 395
    :goto_0
    iget v3, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mTabCount:I

    add-int/lit8 v3, v3, -0x1

    if-ge v2, v3, :cond_4

    .line 396
    iget-object v3, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 397
    invoke-virtual {v3}, Landroid/view/View;->getRight()I

    move-result v5

    add-int/2addr v5, v1

    int-to-float v7, v5

    iget v8, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mDividerPadding:F

    invoke-virtual {v3}, Landroid/view/View;->getRight()I

    move-result v3

    add-int/2addr v3, v1

    int-to-float v9, v3

    int-to-float v3, v0

    iget v5, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mDividerPadding:F

    sub-float v10, v3, v5

    iget-object v11, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mDividerPaint:Landroid/graphics/Paint;

    move-object v6, p1

    invoke-virtual/range {v6 .. v11}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_4
    move-object v6, p1

    .line 403
    iget-boolean p1, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mIndicatorAnimEnable:Z

    if-eqz p1, :cond_5

    .line 404
    iget-boolean p1, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mIsFirstDraw:Z

    if-eqz p1, :cond_6

    .line 405
    iput-boolean v4, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mIsFirstDraw:Z

    .line 406
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->calcIndicatorRect()V

    goto :goto_1

    .line 409
    :cond_5
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->calcIndicatorRect()V

    .line 412
    :cond_6
    :goto_1
    iget-object p1, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mIndicatorDrawable:Landroid/graphics/drawable/GradientDrawable;

    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mIndicatorColor:I

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 413
    iget-object p1, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mIndicatorDrawable:Landroid/graphics/drawable/GradientDrawable;

    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mIndicatorMarginLeft:F

    float-to-int v0, v0

    add-int/2addr v0, v1

    iget-object v2, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mIndicatorRect:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->left:I

    add-int/2addr v0, v2

    iget v2, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mIndicatorMarginTop:F

    float-to-int v2, v2

    iget-object v3, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mIndicatorRect:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->right:I

    add-int/2addr v1, v3

    int-to-float v1, v1

    iget v3, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mIndicatorMarginRight:F

    sub-float/2addr v1, v3

    float-to-int v1, v1

    iget v3, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mIndicatorMarginTop:F

    iget v4, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mIndicatorHeight:F

    add-float/2addr v3, v4

    float-to-int v3, v3

    invoke-virtual {p1, v0, v2, v1, v3}, Landroid/graphics/drawable/GradientDrawable;->setBounds(IIII)V

    .line 416
    iget-object p1, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mIndicatorDrawable:Landroid/graphics/drawable/GradientDrawable;

    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mRadiusArr:[F

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    .line 417
    iget-object p1, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mIndicatorDrawable:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {p1, v6}, Landroid/graphics/drawable/GradientDrawable;->draw(Landroid/graphics/Canvas;)V

    :cond_7
    :goto_2
    return-void
.end method

.method protected onRestoreInstanceState(Landroid/os/Parcelable;)V
    .locals 1

    .line 726
    instance-of v0, p1, Landroid/os/Bundle;

    if-eqz v0, :cond_0

    .line 727
    check-cast p1, Landroid/os/Bundle;

    .line 728
    const-string v0, "mCurrentTab"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mCurrentTab:I

    .line 729
    const-string v0, "instanceState"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    .line 730
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mCurrentTab:I

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    if-lez v0, :cond_0

    .line 731
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mCurrentTab:I

    invoke-direct {p0, v0}, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->updateTabSelection(I)V

    .line 734
    :cond_0
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    return-void
.end method

.method protected onSaveInstanceState()Landroid/os/Parcelable;
    .locals 3

    .line 718
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 719
    const-string v1, "instanceState"

    invoke-super {p0}, Landroid/widget/FrameLayout;->onSaveInstanceState()Landroid/os/Parcelable;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 720
    const-string v1, "mCurrentTab"

    iget v2, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mCurrentTab:I

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    return-object v0
.end method

.method public setCurrentTab(I)V
    .locals 1

    .line 440
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mCurrentTab:I

    iput v0, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mLastTab:I

    .line 441
    iput p1, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mCurrentTab:I

    .line 442
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->updateTabSelection(I)V

    .line 443
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mTFragmentManager1:Lcom/tamsiree/rxui/fragment/TFragmentManager;

    if-eqz v0, :cond_0

    .line 444
    invoke-virtual {v0, p1}, Lcom/tamsiree/rxui/fragment/TFragmentManager;->setFragments(I)V

    .line 446
    :cond_0
    iget-boolean p1, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mIndicatorAnimEnable:Z

    if-eqz p1, :cond_1

    .line 447
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->calcOffset()V

    return-void

    .line 449
    :cond_1
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->invalidate()V

    return-void
.end method

.method public setDividerColor(I)V
    .locals 0

    .line 552
    iput p1, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mDividerColor:I

    .line 553
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->invalidate()V

    return-void
.end method

.method public setDividerPadding(F)V
    .locals 0

    .line 570
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->dp2px(F)I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mDividerPadding:F

    .line 571
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->invalidate()V

    return-void
.end method

.method public setDividerWidth(F)V
    .locals 0

    .line 561
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->dp2px(F)I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mDividerWidth:F

    .line 562
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->invalidate()V

    return-void
.end method

.method public setIndicatorAnimDuration(J)V
    .locals 0

    .line 528
    iput-wide p1, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mIndicatorAnimDuration:J

    return-void
.end method

.method public setIndicatorAnimEnable(Z)V
    .locals 0

    .line 536
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mIndicatorAnimEnable:Z

    return-void
.end method

.method public setIndicatorBounceEnable(Z)V
    .locals 0

    .line 544
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mIndicatorBounceEnable:Z

    return-void
.end method

.method public setIndicatorColor(I)V
    .locals 0

    .line 485
    iput p1, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mIndicatorColor:I

    .line 486
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->invalidate()V

    return-void
.end method

.method public setIndicatorCornerRadius(F)V
    .locals 0

    .line 503
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->dp2px(F)I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mIndicatorCornerRadius:F

    .line 504
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->invalidate()V

    return-void
.end method

.method public setIndicatorHeight(F)V
    .locals 0

    .line 494
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->dp2px(F)I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mIndicatorHeight:F

    .line 495
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->invalidate()V

    return-void
.end method

.method public setIndicatorMargin(FFFF)V
    .locals 0

    .line 423
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->dp2px(F)I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mIndicatorMarginLeft:F

    .line 424
    invoke-virtual {p0, p2}, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->dp2px(F)I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mIndicatorMarginTop:F

    .line 425
    invoke-virtual {p0, p3}, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->dp2px(F)I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mIndicatorMarginRight:F

    .line 426
    invoke-virtual {p0, p4}, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->dp2px(F)I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mIndicatorMarginBottom:F

    .line 427
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->invalidate()V

    return-void
.end method

.method public setMsgMargin(IFF)V
    .locals 3

    .line 681
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mTabCount:I

    if-lt p1, v0, :cond_0

    add-int/lit8 p1, v0, -0x1

    .line 684
    :cond_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    .line 685
    sget v0, Lcom/tamsiree/rxui/R$id;->rtv_msg_tip:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;

    if-eqz v0, :cond_2

    .line 687
    sget v1, Lcom/tamsiree/rxui/R$id;->tv_tab_title:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 688
    iget-object v1, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mTextPaint:Landroid/graphics/Paint;

    iget v2, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mTextsize:F

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 689
    iget-object v1, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mTextPaint:Landroid/graphics/Paint;

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    .line 690
    iget-object p1, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mTextPaint:Landroid/graphics/Paint;

    invoke-virtual {p1}, Landroid/graphics/Paint;->descent()F

    move-result p1

    iget-object v1, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mTextPaint:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/Paint;->ascent()F

    move-result v1

    sub-float/2addr p1, v1

    .line 691
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 693
    invoke-virtual {p0, p2}, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->dp2px(F)I

    move-result p2

    iput p2, v1, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 694
    iget p2, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mHeight:I

    if-lez p2, :cond_1

    int-to-float p2, p2

    sub-float/2addr p2, p1

    float-to-int p1, p2

    div-int/lit8 p1, p1, 0x2

    invoke-virtual {p0, p3}, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->dp2px(F)I

    move-result p2

    sub-int/2addr p1, p2

    goto :goto_0

    :cond_1
    invoke-virtual {p0, p3}, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->dp2px(F)I

    move-result p1

    :goto_0
    iput p1, v1, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 696
    invoke-virtual {v0, v1}, Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_2
    return-void
.end method

.method public setOnTabSelectListener(Lcom/tamsiree/rxui/view/tablayout/listener/OnTabSelectListener;)V
    .locals 0

    .line 713
    iput-object p1, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mListener:Lcom/tamsiree/rxui/view/tablayout/listener/OnTabSelectListener;

    return-void
.end method

.method public setTabData([Ljava/lang/String;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 178
    array-length v0, p1

    if-eqz v0, :cond_0

    .line 182
    iput-object p1, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mTitles:[Ljava/lang/String;

    .line 184
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->notifyDataSetChanged()V

    return-void

    .line 179
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Titles can not be NULL or EMPTY !"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setTabData([Ljava/lang/String;Landroidx/fragment/app/FragmentActivity;ILjava/util/ArrayList;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/String;",
            "Landroidx/fragment/app/FragmentActivity;",
            "I",
            "Ljava/util/ArrayList<",
            "Landroidx/fragment/app/Fragment;",
            ">;)V"
        }
    .end annotation

    .line 191
    new-instance v0, Lcom/tamsiree/rxui/fragment/TFragmentManager;

    invoke-virtual {p2}, Landroidx/fragment/app/FragmentActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p2

    invoke-direct {v0, p2, p3, p4}, Lcom/tamsiree/rxui/fragment/TFragmentManager;-><init>(Landroidx/fragment/app/FragmentManager;ILjava/util/List;)V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mTFragmentManager1:Lcom/tamsiree/rxui/fragment/TFragmentManager;

    .line 192
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->setTabData([Ljava/lang/String;)V

    return-void
.end method

.method public setTabPadding(F)V
    .locals 0

    .line 458
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->dp2px(F)I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mTabPadding:F

    .line 459
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->updateTabStyles()V

    return-void
.end method

.method public setTabSpaceEqual(Z)V
    .locals 0

    .line 467
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mTabSpaceEqual:Z

    .line 468
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->updateTabStyles()V

    return-void
.end method

.method public setTabWidth(F)V
    .locals 0

    .line 476
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->dp2px(F)I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mTabWidth:F

    .line 477
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->updateTabStyles()V

    return-void
.end method

.method public setTextAllCaps(Z)V
    .locals 0

    .line 615
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mTextAllCaps:Z

    .line 616
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->updateTabStyles()V

    return-void
.end method

.method public setTextBold(I)V
    .locals 0

    .line 606
    iput p1, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mTextBold:I

    .line 607
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->updateTabStyles()V

    return-void
.end method

.method public setTextSelectColor(I)V
    .locals 0

    .line 588
    iput p1, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mTextSelectColor:I

    .line 589
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->updateTabStyles()V

    return-void
.end method

.method public setTextUnselectColor(I)V
    .locals 0

    .line 597
    iput p1, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mTextUnselectColor:I

    .line 598
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->updateTabStyles()V

    return-void
.end method

.method public setTextsize(F)V
    .locals 0

    .line 579
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->sp2px(F)I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mTextsize:F

    .line 580
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->updateTabStyles()V

    return-void
.end method

.method public showDot(I)V
    .locals 1

    .line 657
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mTabCount:I

    if-lt p1, v0, :cond_0

    add-int/lit8 p1, v0, -0x1

    :cond_0
    const/4 v0, 0x0

    .line 660
    invoke-virtual {p0, p1, v0}, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->showMsg(II)V

    return-void
.end method

.method public showMsg(II)V
    .locals 3

    .line 632
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mTabCount:I

    const/4 v1, 0x1

    if-lt p1, v0, :cond_0

    add-int/lit8 p1, v0, -0x1

    .line 636
    :cond_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 637
    sget v2, Lcom/tamsiree/rxui/R$id;->rtv_msg_tip:I

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;

    if-eqz v0, :cond_2

    .line 639
    invoke-static {v0, p2}, Lcom/tamsiree/rxui/view/tablayout/tool/TLayoutMsgTool;->show(Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;I)V

    .line 641
    iget-object p2, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mInitSetMap:Landroid/util/SparseArray;

    invoke-virtual {p2, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p2

    if-eqz p2, :cond_1

    iget-object p2, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mInitSetMap:Landroid/util/SparseArray;

    invoke-virtual {p2, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    if-eqz p2, :cond_1

    goto :goto_0

    :cond_1
    const/high16 p2, 0x40000000    # 2.0f

    .line 645
    invoke-virtual {p0, p1, p2, p2}, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->setMsgMargin(IFF)V

    .line 647
    iget-object p2, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mInitSetMap:Landroid/util/SparseArray;

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {p2, p1, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    :cond_2
    :goto_0
    return-void
.end method

.method protected sp2px(F)I
    .locals 1

    .line 743
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->mContext:Landroid/content/Context;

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
