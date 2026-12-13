.class public Lcom/tamsiree/rxui/view/tablayout/TTabLayout;
.super Landroid/widget/FrameLayout;
.source "TTabLayout.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tamsiree/rxui/view/tablayout/TTabLayout$PointEvaluator;,
        Lcom/tamsiree/rxui/view/tablayout/TTabLayout$IndicatorPoint;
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

.field private mCurrentP:Lcom/tamsiree/rxui/view/tablayout/TTabLayout$IndicatorPoint;

.field private mCurrentTab:I

.field private mDividerColor:I

.field private mDividerPadding:F

.field private mDividerPaint:Landroid/graphics/Paint;

.field private mDividerWidth:F

.field private mHeight:I

.field private mIconGravity:I

.field private mIconHeight:F

.field private mIconMargin:F

.field private mIconVisible:Z

.field private mIconWidth:F

.field private mIndicatorAnimDuration:J

.field private mIndicatorAnimEnable:Z

.field private mIndicatorBounceEnable:Z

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

.field private mLastP:Lcom/tamsiree/rxui/view/tablayout/TTabLayout$IndicatorPoint;

.field private mLastTab:I

.field private mListener:Lcom/tamsiree/rxui/view/tablayout/listener/OnTabSelectListener;

.field private mRectPaint:Landroid/graphics/Paint;

.field private mTFragmentManager:Lcom/tamsiree/rxui/fragment/TFragmentManager;

.field private mTabCount:I

.field private mTabEntitys:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/tamsiree/rxui/view/tablayout/listener/TabLayoutModel;",
            ">;"
        }
    .end annotation
.end field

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

.field private mTrianglePaint:Landroid/graphics/Paint;

.field private mTrianglePath:Landroid/graphics/Path;

.field private mUnderlineColor:I

.field private mUnderlineGravity:I

.field private mUnderlineHeight:F

.field private mValueAnimator:Landroid/animation/ValueAnimator;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 130
    invoke-direct {p0, p1, v0, v1}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 134
    invoke-direct {p0, p1, p2, v0}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 3

    .line 138
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 52
    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    iput-object p3, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTabEntitys:Ljava/util/ArrayList;

    .line 60
    new-instance p3, Landroid/graphics/Rect;

    invoke-direct {p3}, Landroid/graphics/Rect;-><init>()V

    iput-object p3, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorRect:Landroid/graphics/Rect;

    .line 61
    new-instance p3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    iput-object p3, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorDrawable:Landroid/graphics/drawable/GradientDrawable;

    .line 62
    new-instance p3, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p3, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p3, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mRectPaint:Landroid/graphics/Paint;

    .line 63
    new-instance p3, Landroid/graphics/Paint;

    invoke-direct {p3, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p3, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mDividerPaint:Landroid/graphics/Paint;

    .line 64
    new-instance p3, Landroid/graphics/Paint;

    invoke-direct {p3, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p3, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTrianglePaint:Landroid/graphics/Paint;

    .line 65
    new-instance p3, Landroid/graphics/Path;

    invoke-direct {p3}, Landroid/graphics/Path;-><init>()V

    iput-object p3, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTrianglePath:Landroid/graphics/Path;

    const/4 p3, 0x0

    .line 66
    iput p3, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorStyle:I

    .line 118
    new-instance v1, Landroid/view/animation/OvershootInterpolator;

    const/high16 v2, 0x3fc00000    # 1.5f

    invoke-direct {v1, v2}, Landroid/view/animation/OvershootInterpolator;-><init>(F)V

    iput-object v1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mInterpolator:Landroid/view/animation/OvershootInterpolator;

    .line 121
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIsFirstDraw:Z

    .line 123
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTextPaint:Landroid/graphics/Paint;

    .line 124
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mInitSetMap:Landroid/util/SparseArray;

    .line 126
    new-instance v0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout$IndicatorPoint;

    invoke-direct {v0, p0}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout$IndicatorPoint;-><init>(Lcom/tamsiree/rxui/view/tablayout/TTabLayout;)V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mCurrentP:Lcom/tamsiree/rxui/view/tablayout/TTabLayout$IndicatorPoint;

    .line 127
    new-instance v0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout$IndicatorPoint;

    invoke-direct {v0, p0}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout$IndicatorPoint;-><init>(Lcom/tamsiree/rxui/view/tablayout/TTabLayout;)V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mLastP:Lcom/tamsiree/rxui/view/tablayout/TTabLayout$IndicatorPoint;

    .line 139
    invoke-virtual {p0, p3}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->setWillNotDraw(Z)V

    .line 140
    invoke-virtual {p0, p3}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->setClipChildren(Z)V

    .line 141
    invoke-virtual {p0, p3}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->setClipToPadding(Z)V

    .line 143
    iput-object p1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mContext:Landroid/content/Context;

    .line 144
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    .line 145
    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->addView(Landroid/view/View;)V

    .line 147
    invoke-direct {p0, p1, p2}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->obtainAttributes(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 150
    const-string v0, "http://schemas.android.com/apk/res/android"

    const-string v1, "layout_height"

    invoke-interface {p2, v0, v1}, Landroid/util/AttributeSet;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 153
    const-string v1, "-1"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 154
    :cond_0
    const-string v1, "-2"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    const v0, 0x10100f5

    .line 156
    filled-new-array {v0}, [I

    move-result-object v0

    .line 157
    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    const/4 p2, -0x2

    .line 158
    invoke-virtual {p1, p3, p2}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mHeight:I

    .line 159
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 162
    :goto_0
    new-instance p1, Lcom/tamsiree/rxui/view/tablayout/TTabLayout$PointEvaluator;

    invoke-direct {p1, p0}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout$PointEvaluator;-><init>(Lcom/tamsiree/rxui/view/tablayout/TTabLayout;)V

    iget-object p2, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mLastP:Lcom/tamsiree/rxui/view/tablayout/TTabLayout$IndicatorPoint;

    iget-object p3, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mCurrentP:Lcom/tamsiree/rxui/view/tablayout/TTabLayout$IndicatorPoint;

    filled-new-array {p2, p3}, [Ljava/lang/Object;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/animation/ValueAnimator;->ofObject(Landroid/animation/TypeEvaluator;[Ljava/lang/Object;)Landroid/animation/ValueAnimator;

    move-result-object p1

    iput-object p1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mValueAnimator:Landroid/animation/ValueAnimator;

    .line 163
    invoke-virtual {p1, p0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    return-void
.end method

.method static synthetic access$000(Lcom/tamsiree/rxui/view/tablayout/TTabLayout;)I
    .locals 0

    .line 41
    iget p0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mCurrentTab:I

    return p0
.end method

.method static synthetic access$100(Lcom/tamsiree/rxui/view/tablayout/TTabLayout;)Lcom/tamsiree/rxui/view/tablayout/listener/OnTabSelectListener;
    .locals 0

    .line 41
    iget-object p0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mListener:Lcom/tamsiree/rxui/view/tablayout/listener/OnTabSelectListener;

    return-object p0
.end method

.method private addTab(ILandroid/view/View;)V
    .locals 4

    .line 259
    sget v0, Lcom/tamsiree/rxui/R$id;->tv_tab_title:I

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 260
    iget-object v1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTabEntitys:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/tamsiree/rxui/view/tablayout/listener/TabLayoutModel;

    invoke-interface {v1}, Lcom/tamsiree/rxui/view/tablayout/listener/TabLayoutModel;->getTabTitle()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 261
    sget v0, Lcom/tamsiree/rxui/R$id;->iv_tab_icon:I

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 262
    iget-object v1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTabEntitys:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/tamsiree/rxui/view/tablayout/listener/TabLayoutModel;

    invoke-interface {v1}, Lcom/tamsiree/rxui/view/tablayout/listener/TabLayoutModel;->getTabUnselectedIcon()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 264
    new-instance v0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout$1;

    invoke-direct {v0, p0}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout$1;-><init>(Lcom/tamsiree/rxui/view/tablayout/TTabLayout;)V

    invoke-virtual {p2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 282
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTabSpaceEqual:Z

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

    .line 285
    :goto_0
    iget v2, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTabWidth:F

    const/4 v3, 0x0

    cmpl-float v2, v2, v3

    if-lez v2, :cond_1

    .line 286
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    iget v2, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTabWidth:F

    float-to-int v2, v2

    invoke-direct {v0, v2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 288
    :cond_1
    iget-object v1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v1, p2, p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private calcIndicatorRect()V
    .locals 4

    .line 377
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    iget v1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mCurrentTab:I

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 378
    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v1

    int-to-float v1, v1

    .line 379
    invoke-virtual {v0}, Landroid/view/View;->getRight()I

    move-result v2

    int-to-float v2, v2

    .line 381
    iget-object v3, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorRect:Landroid/graphics/Rect;

    float-to-int v1, v1

    iput v1, v3, Landroid/graphics/Rect;->left:I

    .line 382
    iget-object v1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorRect:Landroid/graphics/Rect;

    float-to-int v2, v2

    iput v2, v1, Landroid/graphics/Rect;->right:I

    .line 384
    iget v1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorWidth:F

    const/4 v2, 0x0

    cmpg-float v1, v1, v2

    if-gez v1, :cond_0

    return-void

    .line 387
    :cond_0
    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iget v2, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorWidth:F

    sub-float/2addr v0, v2

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v0, v2

    add-float/2addr v1, v0

    .line 389
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorRect:Landroid/graphics/Rect;

    float-to-int v1, v1

    iput v1, v0, Landroid/graphics/Rect;->left:I

    .line 390
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorRect:Landroid/graphics/Rect;

    iget v1, v0, Landroid/graphics/Rect;->left:I

    int-to-float v1, v1

    iget v2, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorWidth:F

    add-float/2addr v1, v2

    float-to-int v1, v1

    iput v1, v0, Landroid/graphics/Rect;->right:I

    return-void
.end method

.method private calcOffset()V
    .locals 4

    .line 350
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    iget v1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mCurrentTab:I

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 351
    iget-object v1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mCurrentP:Lcom/tamsiree/rxui/view/tablayout/TTabLayout$IndicatorPoint;

    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v2

    int-to-float v2, v2

    iput v2, v1, Lcom/tamsiree/rxui/view/tablayout/TTabLayout$IndicatorPoint;->left:F

    .line 352
    iget-object v1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mCurrentP:Lcom/tamsiree/rxui/view/tablayout/TTabLayout$IndicatorPoint;

    invoke-virtual {v0}, Landroid/view/View;->getRight()I

    move-result v0

    int-to-float v0, v0

    iput v0, v1, Lcom/tamsiree/rxui/view/tablayout/TTabLayout$IndicatorPoint;->right:F

    .line 354
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    iget v1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mLastTab:I

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 355
    iget-object v1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mLastP:Lcom/tamsiree/rxui/view/tablayout/TTabLayout$IndicatorPoint;

    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v2

    int-to-float v2, v2

    iput v2, v1, Lcom/tamsiree/rxui/view/tablayout/TTabLayout$IndicatorPoint;->left:F

    .line 356
    iget-object v1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mLastP:Lcom/tamsiree/rxui/view/tablayout/TTabLayout$IndicatorPoint;

    invoke-virtual {v0}, Landroid/view/View;->getRight()I

    move-result v0

    int-to-float v0, v0

    iput v0, v1, Lcom/tamsiree/rxui/view/tablayout/TTabLayout$IndicatorPoint;->right:F

    .line 360
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mLastP:Lcom/tamsiree/rxui/view/tablayout/TTabLayout$IndicatorPoint;

    iget v0, v0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout$IndicatorPoint;->left:F

    iget-object v1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mCurrentP:Lcom/tamsiree/rxui/view/tablayout/TTabLayout$IndicatorPoint;

    iget v1, v1, Lcom/tamsiree/rxui/view/tablayout/TTabLayout$IndicatorPoint;->left:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mLastP:Lcom/tamsiree/rxui/view/tablayout/TTabLayout$IndicatorPoint;

    iget v0, v0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout$IndicatorPoint;->right:F

    iget-object v1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mCurrentP:Lcom/tamsiree/rxui/view/tablayout/TTabLayout$IndicatorPoint;

    iget v1, v1, Lcom/tamsiree/rxui/view/tablayout/TTabLayout$IndicatorPoint;->right:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_0

    .line 361
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->invalidate()V

    return-void

    .line 363
    :cond_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mValueAnimator:Landroid/animation/ValueAnimator;

    iget-object v1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mLastP:Lcom/tamsiree/rxui/view/tablayout/TTabLayout$IndicatorPoint;

    iget-object v2, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mCurrentP:Lcom/tamsiree/rxui/view/tablayout/TTabLayout$IndicatorPoint;

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setObjectValues([Ljava/lang/Object;)V

    .line 364
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorBounceEnable:Z

    if-eqz v0, :cond_1

    .line 365
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mValueAnimator:Landroid/animation/ValueAnimator;

    iget-object v1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mInterpolator:Landroid/view/animation/OvershootInterpolator;

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 368
    :cond_1
    iget-wide v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorAnimDuration:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-gez v0, :cond_3

    .line 369
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorBounceEnable:Z

    if-eqz v0, :cond_2

    const-wide/16 v0, 0x1f4

    goto :goto_0

    :cond_2
    const-wide/16 v0, 0xfa

    :goto_0
    iput-wide v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorAnimDuration:J

    .line 371
    :cond_3
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mValueAnimator:Landroid/animation/ValueAnimator;

    iget-wide v1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorAnimDuration:J

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 372
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mValueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method

.method private obtainAttributes(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 10

    .line 167
    sget-object v0, Lcom/tamsiree/rxui/R$styleable;->TTabLayout:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 169
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TTabLayout_indicator_style:I

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorStyle:I

    .line 170
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TTabLayout_indicator_color:I

    iget v1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorStyle:I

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

    iput p2, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorColor:I

    .line 171
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TTabLayout_indicator_height:I

    iget v1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorStyle:I

    const/4 v4, -0x1

    const/4 v5, 0x1

    if-ne v1, v5, :cond_1

    const/high16 v1, 0x40800000    # 4.0f

    goto :goto_2

    :cond_1
    if-ne v1, v3, :cond_2

    move v1, v4

    goto :goto_1

    :cond_2
    move v1, v3

    :goto_1
    int-to-float v1, v1

    .line 172
    :goto_2
    invoke-virtual {p0, v1}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->dp2px(F)I

    move-result v1

    int-to-float v1, v1

    .line 171
    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorHeight:F

    .line 173
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TTabLayout_indicator_width:I

    iget v1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorStyle:I

    const/high16 v6, 0x41200000    # 10.0f

    const/high16 v7, -0x40800000    # -1.0f

    if-ne v1, v5, :cond_3

    move v1, v6

    goto :goto_3

    :cond_3
    move v1, v7

    :goto_3
    invoke-virtual {p0, v1}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->dp2px(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorWidth:F

    .line 174
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TTabLayout_indicator_corner_radius:I

    iget v1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorStyle:I

    const/4 v8, 0x0

    if-ne v1, v3, :cond_4

    move v1, v7

    goto :goto_4

    :cond_4
    move v1, v8

    :goto_4
    invoke-virtual {p0, v1}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->dp2px(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorCornerRadius:F

    .line 175
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TTabLayout_indicator_margin_left:I

    invoke-virtual {p0, v8}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->dp2px(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorMarginLeft:F

    .line 176
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TTabLayout_indicator_margin_top:I

    iget v1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorStyle:I

    const/high16 v9, 0x40e00000    # 7.0f

    if-ne v1, v3, :cond_5

    move v1, v9

    goto :goto_5

    :cond_5
    move v1, v8

    :goto_5
    invoke-virtual {p0, v1}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->dp2px(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorMarginTop:F

    .line 177
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TTabLayout_indicator_margin_right:I

    invoke-virtual {p0, v8}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->dp2px(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorMarginRight:F

    .line 178
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TTabLayout_indicator_margin_bottom:I

    iget v1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorStyle:I

    if-ne v1, v3, :cond_6

    goto :goto_6

    :cond_6
    move v9, v8

    :goto_6
    invoke-virtual {p0, v9}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->dp2px(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorMarginBottom:F

    .line 179
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TTabLayout_indicator_anim_enable:I

    invoke-virtual {p1, p2, v5}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    iput-boolean p2, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorAnimEnable:Z

    .line 180
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TTabLayout_indicator_bounce_enable:I

    invoke-virtual {p1, p2, v5}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    iput-boolean p2, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorBounceEnable:Z

    .line 181
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TTabLayout_indicator_anim_duration:I

    invoke-virtual {p1, p2, v4}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    int-to-long v3, p2

    iput-wide v3, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorAnimDuration:J

    .line 182
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TTabLayout_indicator_gravity:I

    const/16 v1, 0x50

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorGravity:I

    .line 184
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TTabLayout_underline_color:I

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {p1, p2, v3}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mUnderlineColor:I

    .line 185
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TTabLayout_underline_height:I

    invoke-virtual {p0, v8}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->dp2px(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {p1, p2, v3}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mUnderlineHeight:F

    .line 186
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TTabLayout_underline_gravity:I

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mUnderlineGravity:I

    .line 188
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TTabLayout_divider_color:I

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mDividerColor:I

    .line 189
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TTabLayout_divider_width:I

    invoke-virtual {p0, v8}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->dp2px(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mDividerWidth:F

    .line 190
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TTabLayout_divider_padding:I

    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {p0, v1}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->dp2px(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mDividerPadding:F

    .line 192
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TTabLayout_titlesize:I

    const/high16 v1, 0x41500000    # 13.0f

    invoke-virtual {p0, v1}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->sp2px(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTextsize:F

    .line 193
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TTabLayout_textSelectColor:I

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTextSelectColor:I

    .line 194
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TTabLayout_textUnSelectColor:I

    const-string v1, "#AAffffff"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTextUnselectColor:I

    .line 195
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TTabLayout_textBold:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTextBold:I

    .line 196
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TTabLayout_textAllCaps:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    iput-boolean p2, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTextAllCaps:Z

    .line 198
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TTabLayout_iconVisible:I

    invoke-virtual {p1, p2, v5}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    iput-boolean p2, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIconVisible:Z

    .line 199
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TTabLayout_icon_gravity:I

    const/16 v0, 0x30

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIconGravity:I

    .line 200
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TTabLayout_iconWidth:I

    invoke-virtual {p0, v8}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->dp2px(F)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIconWidth:F

    .line 201
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TTabLayout_iconHeight:I

    invoke-virtual {p0, v8}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->dp2px(F)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIconHeight:F

    .line 202
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TTabLayout_iconMargin:I

    const/high16 v0, 0x40200000    # 2.5f

    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->dp2px(F)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIconMargin:F

    .line 204
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TTabLayout_tab_space_equal:I

    invoke-virtual {p1, p2, v5}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    iput-boolean p2, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTabSpaceEqual:Z

    .line 205
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TTabLayout_tab_width:I

    invoke-virtual {p0, v7}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->dp2px(F)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTabWidth:F

    .line 206
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TTabLayout_tab_padding:I

    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTabSpaceEqual:Z

    if-nez v0, :cond_8

    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTabWidth:F

    cmpl-float v0, v0, v8

    if-lez v0, :cond_7

    goto :goto_7

    :cond_7
    invoke-virtual {p0, v6}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->dp2px(F)I

    move-result v0

    goto :goto_8

    :cond_8
    :goto_7
    invoke-virtual {p0, v8}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->dp2px(F)I

    move-result v0

    :goto_8
    int-to-float v0, v0

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTabPadding:F

    .line 208
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method

.method private updateTabSelection(I)V
    .locals 7

    const/4 v0, 0x0

    move v1, v0

    .line 335
    :goto_0
    iget v2, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTabCount:I

    if-ge v1, v2, :cond_4

    .line 336
    iget-object v2, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    const/4 v3, 0x1

    if-ne v1, p1, :cond_0

    move v4, v3

    goto :goto_1

    :cond_0
    move v4, v0

    .line 338
    :goto_1
    sget v5, Lcom/tamsiree/rxui/R$id;->tv_tab_title:I

    invoke-virtual {v2, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    if-eqz v4, :cond_1

    .line 339
    iget v6, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTextSelectColor:I

    goto :goto_2

    :cond_1
    iget v6, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTextUnselectColor:I

    :goto_2
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 340
    sget v6, Lcom/tamsiree/rxui/R$id;->iv_tab_icon:I

    invoke-virtual {v2, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    .line 341
    iget-object v6, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTabEntitys:Ljava/util/ArrayList;

    invoke-virtual {v6, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/tamsiree/rxui/view/tablayout/listener/TabLayoutModel;

    if-eqz v4, :cond_2

    .line 342
    invoke-interface {v6}, Lcom/tamsiree/rxui/view/tablayout/listener/TabLayoutModel;->getTabSelectedIcon()I

    move-result v6

    goto :goto_3

    :cond_2
    invoke-interface {v6}, Lcom/tamsiree/rxui/view/tablayout/listener/TabLayoutModel;->getTabUnselectedIcon()I

    move-result v6

    :goto_3
    invoke-virtual {v2, v6}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 343
    iget v2, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTextBold:I

    if-ne v2, v3, :cond_3

    .line 344
    invoke-virtual {v5}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v2

    invoke-virtual {v2, v4}, Landroid/text/TextPaint;->setFakeBoldText(Z)V

    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_4
    return-void
.end method

.method private updateTabStyles()V
    .locals 8

    const/4 v0, 0x0

    move v1, v0

    .line 292
    :goto_0
    iget v2, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTabCount:I

    if-ge v1, v2, :cond_b

    .line 293
    iget-object v2, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 294
    iget v3, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTabPadding:F

    float-to-int v4, v3

    float-to-int v3, v3

    invoke-virtual {v2, v4, v0, v3, v0}, Landroid/view/View;->setPadding(IIII)V

    .line 295
    sget v3, Lcom/tamsiree/rxui/R$id;->tv_tab_title:I

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 296
    iget v4, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mCurrentTab:I

    if-ne v1, v4, :cond_0

    iget v4, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTextSelectColor:I

    goto :goto_1

    :cond_0
    iget v4, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTextUnselectColor:I

    :goto_1
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 297
    iget v4, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTextsize:F

    invoke-virtual {v3, v0, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 299
    iget-boolean v4, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTextAllCaps:Z

    if-eqz v4, :cond_1

    .line 300
    invoke-virtual {v3}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 303
    :cond_1
    iget v4, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTextBold:I

    const/4 v5, 0x2

    if-ne v4, v5, :cond_2

    .line 304
    invoke-virtual {v3}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v3

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setFakeBoldText(Z)V

    goto :goto_2

    :cond_2
    if-nez v4, :cond_3

    .line 306
    invoke-virtual {v3}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v3

    invoke-virtual {v3, v0}, Landroid/text/TextPaint;->setFakeBoldText(Z)V

    .line 309
    :cond_3
    :goto_2
    sget v3, Lcom/tamsiree/rxui/R$id;->iv_tab_icon:I

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    .line 310
    iget-boolean v3, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIconVisible:Z

    if-eqz v3, :cond_a

    .line 311
    invoke-virtual {v2, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 312
    iget-object v3, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTabEntitys:Ljava/util/ArrayList;

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/tamsiree/rxui/view/tablayout/listener/TabLayoutModel;

    .line 313
    iget v4, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mCurrentTab:I

    if-ne v1, v4, :cond_4

    invoke-interface {v3}, Lcom/tamsiree/rxui/view/tablayout/listener/TabLayoutModel;->getTabSelectedIcon()I

    move-result v3

    goto :goto_3

    :cond_4
    invoke-interface {v3}, Lcom/tamsiree/rxui/view/tablayout/listener/TabLayoutModel;->getTabUnselectedIcon()I

    move-result v3

    :goto_3
    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 314
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    iget v4, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIconWidth:F

    const/4 v5, 0x0

    cmpg-float v6, v4, v5

    const/4 v7, -0x2

    if-gtz v6, :cond_5

    move v4, v7

    goto :goto_4

    :cond_5
    float-to-int v4, v4

    :goto_4
    iget v6, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIconHeight:F

    cmpg-float v5, v6, v5

    if-gtz v5, :cond_6

    goto :goto_5

    :cond_6
    float-to-int v7, v6

    :goto_5
    invoke-direct {v3, v4, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 317
    iget v4, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIconGravity:I

    const/4 v5, 0x3

    if-ne v4, v5, :cond_7

    .line 318
    iget v4, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIconMargin:F

    float-to-int v4, v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    goto :goto_6

    :cond_7
    const/4 v5, 0x5

    if-ne v4, v5, :cond_8

    .line 320
    iget v4, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIconMargin:F

    float-to-int v4, v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    goto :goto_6

    :cond_8
    const/16 v5, 0x50

    if-ne v4, v5, :cond_9

    .line 322
    iget v4, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIconMargin:F

    float-to-int v4, v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    goto :goto_6

    .line 324
    :cond_9
    iget v4, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIconMargin:F

    float-to-int v4, v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 327
    :goto_6
    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_7

    :cond_a
    const/16 v3, 0x8

    .line 329
    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    :goto_7
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    :cond_b
    return-void
.end method


# virtual methods
.method protected dp2px(F)I
    .locals 1

    .line 942
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mContext:Landroid/content/Context;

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

    .line 531
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mCurrentTab:I

    return v0
.end method

.method public getDividerColor()I
    .locals 1

    .line 680
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mDividerColor:I

    return v0
.end method

.method public getDividerPadding()F
    .locals 1

    .line 698
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mDividerPadding:F

    return v0
.end method

.method public getDividerWidth()F
    .locals 1

    .line 689
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mDividerWidth:F

    return v0
.end method

.method public getIconGravity()I
    .locals 1

    .line 752
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIconGravity:I

    return v0
.end method

.method public getIconHeight()F
    .locals 1

    .line 770
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIconHeight:F

    return v0
.end method

.method public getIconMargin()F
    .locals 1

    .line 779
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIconMargin:F

    return v0
.end method

.method public getIconView(I)Landroid/widget/ImageView;
    .locals 1

    .line 799
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    .line 800
    sget v0, Lcom/tamsiree/rxui/R$id;->iv_tab_icon:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    return-object p1
.end method

.method public getIconWidth()F
    .locals 1

    .line 761
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIconWidth:F

    return v0
.end method

.method public getIndicatorAnimDuration()J
    .locals 2

    .line 638
    iget-wide v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorAnimDuration:J

    return-wide v0
.end method

.method public getIndicatorColor()I
    .locals 1

    .line 586
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorColor:I

    return v0
.end method

.method public getIndicatorCornerRadius()F
    .locals 1

    .line 613
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorCornerRadius:F

    return v0
.end method

.method public getIndicatorHeight()F
    .locals 1

    .line 595
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorHeight:F

    return v0
.end method

.method public getIndicatorMarginBottom()F
    .locals 1

    .line 634
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorMarginBottom:F

    return v0
.end method

.method public getIndicatorMarginLeft()F
    .locals 1

    .line 622
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorMarginLeft:F

    return v0
.end method

.method public getIndicatorMarginRight()F
    .locals 1

    .line 630
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorMarginRight:F

    return v0
.end method

.method public getIndicatorMarginTop()F
    .locals 1

    .line 626
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorMarginTop:F

    return v0
.end method

.method public getIndicatorStyle()I
    .locals 1

    .line 550
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorStyle:I

    return v0
.end method

.method public getIndicatorWidth()F
    .locals 1

    .line 604
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorWidth:F

    return v0
.end method

.method public getMsgView(I)Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;
    .locals 1

    .line 908
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTabCount:I

    if-lt p1, v0, :cond_0

    add-int/lit8 p1, v0, -0x1

    .line 911
    :cond_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    .line 912
    sget v0, Lcom/tamsiree/rxui/R$id;->rtv_msg_tip:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;

    return-object p1
.end method

.method public getTabCount()I
    .locals 1

    .line 527
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTabCount:I

    return v0
.end method

.method public getTabPadding()F
    .locals 1

    .line 559
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTabPadding:F

    return v0
.end method

.method public getTabWidth()F
    .locals 1

    .line 577
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTabWidth:F

    return v0
.end method

.method public getTextBold()I
    .locals 1

    .line 734
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTextBold:I

    return v0
.end method

.method public getTextSelectColor()I
    .locals 1

    .line 716
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTextSelectColor:I

    return v0
.end method

.method public getTextUnselectColor()I
    .locals 1

    .line 725
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTextUnselectColor:I

    return v0
.end method

.method public getTextsize()F
    .locals 1

    .line 707
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTextsize:F

    return v0
.end method

.method public getTitleView(I)Landroid/widget/TextView;
    .locals 1

    .line 805
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    .line 806
    sget v0, Lcom/tamsiree/rxui/R$id;->tv_tab_title:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    return-object p1
.end method

.method public getUnderlineColor()I
    .locals 1

    .line 662
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mUnderlineColor:I

    return v0
.end method

.method public getUnderlineHeight()F
    .locals 1

    .line 671
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mUnderlineHeight:F

    return v0
.end method

.method public hideMsg(I)V
    .locals 1

    .line 854
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTabCount:I

    if-lt p1, v0, :cond_0

    add-int/lit8 p1, v0, -0x1

    .line 858
    :cond_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    .line 859
    sget v0, Lcom/tamsiree/rxui/R$id;->rtv_msg_tip:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;

    if-eqz p1, :cond_1

    const/16 v0, 0x8

    .line 861
    invoke-virtual {p1, v0}, Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;->setVisibility(I)V

    :cond_1
    return-void
.end method

.method public isIconVisible()Z
    .locals 1

    .line 790
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIconVisible:Z

    return v0
.end method

.method public isIndicatorAnimEnable()Z
    .locals 1

    .line 646
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorAnimEnable:Z

    return v0
.end method

.method public isIndicatorBounceEnable()Z
    .locals 1

    .line 654
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorBounceEnable:Z

    return v0
.end method

.method public isTabSpaceEqual()Z
    .locals 1

    .line 568
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTabSpaceEqual:Z

    return v0
.end method

.method public isTextAllCaps()Z
    .locals 1

    .line 743
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTextAllCaps:Z

    return v0
.end method

.method public notifyDataSetChanged()V
    .locals 4

    .line 234
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 235
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTabEntitys:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTabCount:I

    const/4 v0, 0x0

    .line 237
    :goto_0
    iget v1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTabCount:I

    if-ge v0, v1, :cond_3

    .line 238
    iget v1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIconGravity:I

    const/4 v2, 0x3

    const/4 v3, 0x0

    if-ne v1, v2, :cond_0

    .line 239
    iget-object v1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mContext:Landroid/content/Context;

    sget v2, Lcom/tamsiree/rxui/R$layout;->layout_tab_left:I

    invoke-static {v1, v2, v3}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    goto :goto_1

    :cond_0
    const/4 v2, 0x5

    if-ne v1, v2, :cond_1

    .line 241
    iget-object v1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mContext:Landroid/content/Context;

    sget v2, Lcom/tamsiree/rxui/R$layout;->layout_tab_right:I

    invoke-static {v1, v2, v3}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    goto :goto_1

    :cond_1
    const/16 v2, 0x50

    if-ne v1, v2, :cond_2

    .line 243
    iget-object v1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mContext:Landroid/content/Context;

    sget v2, Lcom/tamsiree/rxui/R$layout;->layout_tab_bottom:I

    invoke-static {v1, v2, v3}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    goto :goto_1

    .line 245
    :cond_2
    iget-object v1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mContext:Landroid/content/Context;

    sget v2, Lcom/tamsiree/rxui/R$layout;->layout_tab_top:I

    invoke-static {v1, v2, v3}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    .line 248
    :goto_1
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 249
    invoke-direct {p0, v0, v1}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->addTab(ILandroid/view/View;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 252
    :cond_3
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->updateTabStyles()V

    return-void
.end method

.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 3

    .line 396
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    iget v1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mCurrentTab:I

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 397
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/tamsiree/rxui/view/tablayout/TTabLayout$IndicatorPoint;

    .line 398
    iget-object v1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorRect:Landroid/graphics/Rect;

    iget v2, p1, Lcom/tamsiree/rxui/view/tablayout/TTabLayout$IndicatorPoint;->left:F

    float-to-int v2, v2

    iput v2, v1, Landroid/graphics/Rect;->left:I

    .line 399
    iget-object v1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorRect:Landroid/graphics/Rect;

    iget v2, p1, Lcom/tamsiree/rxui/view/tablayout/TTabLayout$IndicatorPoint;->right:F

    float-to-int v2, v2

    iput v2, v1, Landroid/graphics/Rect;->right:I

    .line 401
    iget v1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorWidth:F

    const/4 v2, 0x0

    cmpg-float v1, v1, v2

    if-gez v1, :cond_0

    goto :goto_0

    .line 404
    :cond_0
    iget p1, p1, Lcom/tamsiree/rxui/view/tablayout/TTabLayout$IndicatorPoint;->left:F

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iget v1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorWidth:F

    sub-float/2addr v0, v1

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    add-float/2addr p1, v0

    .line 406
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorRect:Landroid/graphics/Rect;

    float-to-int p1, p1

    iput p1, v0, Landroid/graphics/Rect;->left:I

    .line 407
    iget-object p1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorRect:Landroid/graphics/Rect;

    iget v0, p1, Landroid/graphics/Rect;->left:I

    int-to-float v0, v0

    iget v1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorWidth:F

    add-float/2addr v0, v1

    float-to-int v0, v0

    iput v0, p1, Landroid/graphics/Rect;->right:I

    .line 409
    :goto_0
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->invalidate()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 12

    .line 414
    invoke-super/range {p0 .. p1}, Landroid/widget/FrameLayout;->onDraw(Landroid/graphics/Canvas;)V

    .line 416
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->isInEditMode()Z

    move-result v0

    if-nez v0, :cond_c

    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTabCount:I

    if-gtz v0, :cond_0

    goto/16 :goto_4

    .line 420
    :cond_0
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->getHeight()I

    move-result v6

    .line 421
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->getPaddingLeft()I

    move-result v7

    .line 423
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mDividerWidth:F

    const/4 v8, 0x0

    cmpl-float v1, v0, v8

    const/4 v9, 0x0

    const/4 v10, 0x1

    if-lez v1, :cond_1

    .line 424
    iget-object v1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mDividerPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 425
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mDividerPaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mDividerColor:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    move v11, v9

    .line 426
    :goto_0
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTabCount:I

    sub-int/2addr v0, v10

    if-ge v11, v0, :cond_1

    .line 427
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v11}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 428
    invoke-virtual {v0}, Landroid/view/View;->getRight()I

    move-result v1

    add-int/2addr v1, v7

    int-to-float v1, v1

    iget v2, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mDividerPadding:F

    invoke-virtual {v0}, Landroid/view/View;->getRight()I

    move-result v0

    add-int/2addr v0, v7

    int-to-float v3, v0

    int-to-float v0, v6

    iget v4, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mDividerPadding:F

    sub-float v4, v0, v4

    iget-object v5, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mDividerPaint:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-int/lit8 v11, v11, 0x1

    goto :goto_0

    .line 433
    :cond_1
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mUnderlineHeight:F

    cmpl-float v0, v0, v8

    const/16 v11, 0x50

    if-lez v0, :cond_3

    .line 434
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mRectPaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mUnderlineColor:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 435
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mUnderlineGravity:I

    if-ne v0, v11, :cond_2

    int-to-float v1, v7

    int-to-float v4, v6

    .line 436
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mUnderlineHeight:F

    sub-float v2, v4, v0

    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getWidth()I

    move-result v0

    add-int/2addr v0, v7

    int-to-float v3, v0

    iget-object v5, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mRectPaint:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    goto :goto_1

    :cond_2
    int-to-float v1, v7

    .line 438
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getWidth()I

    move-result v0

    add-int/2addr v0, v7

    int-to-float v3, v0

    iget v4, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mUnderlineHeight:F

    iget-object v5, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mRectPaint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 443
    :cond_3
    :goto_1
    iget-boolean v1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorAnimEnable:Z

    if-eqz v1, :cond_4

    .line 444
    iget-boolean v1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIsFirstDraw:Z

    if-eqz v1, :cond_5

    .line 445
    iput-boolean v9, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIsFirstDraw:Z

    .line 446
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->calcIndicatorRect()V

    goto :goto_2

    .line 449
    :cond_4
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->calcIndicatorRect()V

    .line 453
    :cond_5
    :goto_2
    iget v1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorStyle:I

    const/4 v2, 0x2

    if-ne v1, v10, :cond_6

    .line 454
    iget v1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorHeight:F

    cmpl-float v1, v1, v8

    if-lez v1, :cond_c

    .line 455
    iget-object v1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTrianglePaint:Landroid/graphics/Paint;

    iget v3, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorColor:I

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 456
    iget-object v1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTrianglePath:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    .line 457
    iget-object v1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTrianglePath:Landroid/graphics/Path;

    iget-object v3, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorRect:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->left:I

    add-int/2addr v3, v7

    int-to-float v3, v3

    int-to-float v4, v6

    invoke-virtual {v1, v3, v4}, Landroid/graphics/Path;->moveTo(FF)V

    .line 458
    iget-object v1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTrianglePath:Landroid/graphics/Path;

    iget-object v3, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorRect:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->left:I

    div-int/2addr v3, v2

    add-int/2addr v3, v7

    iget-object v5, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorRect:Landroid/graphics/Rect;

    iget v5, v5, Landroid/graphics/Rect;->right:I

    div-int/2addr v5, v2

    add-int/2addr v3, v5

    int-to-float v2, v3

    iget v3, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorHeight:F

    sub-float v3, v4, v3

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 459
    iget-object v1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTrianglePath:Landroid/graphics/Path;

    iget-object v2, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorRect:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->right:I

    add-int/2addr v7, v2

    int-to-float v2, v7

    invoke-virtual {v1, v2, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 460
    iget-object v1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTrianglePath:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    .line 461
    iget-object v1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTrianglePath:Landroid/graphics/Path;

    iget-object v2, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTrianglePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    return-void

    :cond_6
    if-ne v1, v2, :cond_a

    .line 464
    iget v1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorHeight:F

    cmpg-float v1, v1, v8

    if-gez v1, :cond_7

    int-to-float v1, v6

    .line 465
    iget v2, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorMarginTop:F

    sub-float/2addr v1, v2

    iget v2, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorMarginBottom:F

    sub-float/2addr v1, v2

    iput v1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorHeight:F

    .line 470
    :cond_7
    iget v1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorHeight:F

    cmpl-float v2, v1, v8

    if-lez v2, :cond_c

    .line 471
    iget v2, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorCornerRadius:F

    cmpg-float v3, v2, v8

    const/high16 v4, 0x40000000    # 2.0f

    if-ltz v3, :cond_8

    div-float v3, v1, v4

    cmpl-float v2, v2, v3

    if-lez v2, :cond_9

    :cond_8
    div-float/2addr v1, v4

    .line 472
    iput v1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorCornerRadius:F

    .line 475
    :cond_9
    iget-object v1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorDrawable:Landroid/graphics/drawable/GradientDrawable;

    iget v2, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorColor:I

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 476
    iget-object v1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorDrawable:Landroid/graphics/drawable/GradientDrawable;

    iget v2, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorMarginLeft:F

    float-to-int v2, v2

    add-int/2addr v2, v7

    iget-object v3, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorRect:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->left:I

    add-int/2addr v2, v3

    iget v3, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorMarginTop:F

    float-to-int v3, v3

    iget-object v4, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorRect:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->right:I

    add-int/2addr v7, v4

    int-to-float v4, v7

    iget v5, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorMarginRight:F

    sub-float/2addr v4, v5

    float-to-int v4, v4

    iget v5, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorMarginTop:F

    iget v6, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorHeight:F

    add-float/2addr v5, v6

    float-to-int v5, v5

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setBounds(IIII)V

    .line 479
    iget-object v1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorDrawable:Landroid/graphics/drawable/GradientDrawable;

    iget v2, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorCornerRadius:F

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 480
    iget-object v1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorDrawable:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v1, p1}, Landroid/graphics/drawable/GradientDrawable;->draw(Landroid/graphics/Canvas;)V

    return-void

    .line 488
    :cond_a
    iget v1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorHeight:F

    cmpl-float v1, v1, v8

    if-lez v1, :cond_c

    .line 489
    iget-object v1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorDrawable:Landroid/graphics/drawable/GradientDrawable;

    iget v2, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorColor:I

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 490
    iget v1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorGravity:I

    if-ne v1, v11, :cond_b

    .line 491
    iget-object v1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorDrawable:Landroid/graphics/drawable/GradientDrawable;

    iget v2, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorMarginLeft:F

    float-to-int v2, v2

    add-int/2addr v2, v7

    iget-object v3, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorRect:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->left:I

    add-int/2addr v2, v3

    iget v3, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorHeight:F

    float-to-int v3, v3

    sub-int v3, v6, v3

    iget v4, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorMarginBottom:F

    float-to-int v4, v4

    sub-int/2addr v3, v4

    iget-object v4, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorRect:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->right:I

    add-int/2addr v7, v4

    iget v4, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorMarginRight:F

    float-to-int v4, v4

    sub-int/2addr v7, v4

    iget v4, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorMarginBottom:F

    float-to-int v4, v4

    sub-int/2addr v6, v4

    invoke-virtual {v1, v2, v3, v7, v6}, Landroid/graphics/drawable/GradientDrawable;->setBounds(IIII)V

    goto :goto_3

    .line 496
    :cond_b
    iget-object v1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorDrawable:Landroid/graphics/drawable/GradientDrawable;

    iget v2, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorMarginLeft:F

    float-to-int v2, v2

    add-int/2addr v2, v7

    iget-object v3, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorRect:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->left:I

    add-int/2addr v2, v3

    iget v3, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorMarginTop:F

    float-to-int v3, v3

    iget-object v4, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorRect:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->right:I

    add-int/2addr v7, v4

    iget v4, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorMarginRight:F

    float-to-int v4, v4

    sub-int/2addr v7, v4

    iget v4, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorHeight:F

    float-to-int v4, v4

    iget v5, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorMarginTop:F

    float-to-int v5, v5

    add-int/2addr v4, v5

    invoke-virtual {v1, v2, v3, v7, v4}, Landroid/graphics/drawable/GradientDrawable;->setBounds(IIII)V

    .line 501
    :goto_3
    iget-object v1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorDrawable:Landroid/graphics/drawable/GradientDrawable;

    iget v2, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorCornerRadius:F

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 502
    iget-object v1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorDrawable:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v1, p1}, Landroid/graphics/drawable/GradientDrawable;->draw(Landroid/graphics/Canvas;)V

    :cond_c
    :goto_4
    return-void
.end method

.method protected onRestoreInstanceState(Landroid/os/Parcelable;)V
    .locals 1

    .line 930
    instance-of v0, p1, Landroid/os/Bundle;

    if-eqz v0, :cond_0

    .line 931
    check-cast p1, Landroid/os/Bundle;

    .line 932
    const-string v0, "mCurrentTab"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mCurrentTab:I

    .line 933
    const-string v0, "instanceState"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    .line 934
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mCurrentTab:I

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    if-lez v0, :cond_0

    .line 935
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mCurrentTab:I

    invoke-direct {p0, v0}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->updateTabSelection(I)V

    .line 938
    :cond_0
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    return-void
.end method

.method protected onSaveInstanceState()Landroid/os/Parcelable;
    .locals 3

    .line 922
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 923
    const-string v1, "instanceState"

    invoke-super {p0}, Landroid/widget/FrameLayout;->onSaveInstanceState()Landroid/os/Parcelable;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 924
    const-string v1, "mCurrentTab"

    iget v2, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mCurrentTab:I

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    return-object v0
.end method

.method public setCurrentTab(I)V
    .locals 1

    .line 536
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mCurrentTab:I

    iput v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mLastTab:I

    .line 537
    iput p1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mCurrentTab:I

    .line 538
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->updateTabSelection(I)V

    .line 539
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTFragmentManager:Lcom/tamsiree/rxui/fragment/TFragmentManager;

    if-eqz v0, :cond_0

    .line 540
    invoke-virtual {v0, p1}, Lcom/tamsiree/rxui/fragment/TFragmentManager;->setFragments(I)V

    .line 542
    :cond_0
    iget-boolean p1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorAnimEnable:Z

    if-eqz p1, :cond_1

    .line 543
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->calcOffset()V

    return-void

    .line 545
    :cond_1
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->invalidate()V

    return-void
.end method

.method public setDividerColor(I)V
    .locals 0

    .line 684
    iput p1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mDividerColor:I

    .line 685
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->invalidate()V

    return-void
.end method

.method public setDividerPadding(F)V
    .locals 0

    .line 702
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->dp2px(F)I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mDividerPadding:F

    .line 703
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->invalidate()V

    return-void
.end method

.method public setDividerWidth(F)V
    .locals 0

    .line 693
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->dp2px(F)I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mDividerWidth:F

    .line 694
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->invalidate()V

    return-void
.end method

.method public setIconGravity(I)V
    .locals 0

    .line 756
    iput p1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIconGravity:I

    .line 757
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->notifyDataSetChanged()V

    return-void
.end method

.method public setIconHeight(F)V
    .locals 0

    .line 774
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->dp2px(F)I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIconHeight:F

    .line 775
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->updateTabStyles()V

    return-void
.end method

.method public setIconMargin(F)V
    .locals 0

    .line 785
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->dp2px(F)I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIconMargin:F

    .line 786
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->updateTabStyles()V

    return-void
.end method

.method public setIconVisible(Z)V
    .locals 0

    .line 794
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIconVisible:Z

    .line 795
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->updateTabStyles()V

    return-void
.end method

.method public setIconWidth(F)V
    .locals 0

    .line 765
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->dp2px(F)I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIconWidth:F

    .line 766
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->updateTabStyles()V

    return-void
.end method

.method public setIndicatorAnimDuration(J)V
    .locals 0

    .line 642
    iput-wide p1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorAnimDuration:J

    return-void
.end method

.method public setIndicatorAnimEnable(Z)V
    .locals 0

    .line 650
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorAnimEnable:Z

    return-void
.end method

.method public setIndicatorBounceEnable(Z)V
    .locals 0

    .line 658
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorBounceEnable:Z

    return-void
.end method

.method public setIndicatorColor(I)V
    .locals 0

    .line 590
    iput p1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorColor:I

    .line 591
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->invalidate()V

    return-void
.end method

.method public setIndicatorCornerRadius(F)V
    .locals 0

    .line 617
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->dp2px(F)I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorCornerRadius:F

    .line 618
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->invalidate()V

    return-void
.end method

.method public setIndicatorGravity(I)V
    .locals 0

    .line 508
    iput p1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorGravity:I

    .line 509
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->invalidate()V

    return-void
.end method

.method public setIndicatorHeight(F)V
    .locals 0

    .line 599
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->dp2px(F)I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorHeight:F

    .line 600
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->invalidate()V

    return-void
.end method

.method public setIndicatorMargin(FFFF)V
    .locals 0

    .line 514
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->dp2px(F)I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorMarginLeft:F

    .line 515
    invoke-virtual {p0, p2}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->dp2px(F)I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorMarginTop:F

    .line 516
    invoke-virtual {p0, p3}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->dp2px(F)I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorMarginRight:F

    .line 517
    invoke-virtual {p0, p4}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->dp2px(F)I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorMarginBottom:F

    .line 518
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->invalidate()V

    return-void
.end method

.method public setIndicatorStyle(I)V
    .locals 0

    .line 554
    iput p1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorStyle:I

    .line 555
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->invalidate()V

    return-void
.end method

.method public setIndicatorWidth(F)V
    .locals 0

    .line 608
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->dp2px(F)I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIndicatorWidth:F

    .line 609
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->invalidate()V

    return-void
.end method

.method public setMsgMargin(IFF)V
    .locals 6

    .line 871
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTabCount:I

    if-lt p1, v0, :cond_0

    add-int/lit8 p1, v0, -0x1

    .line 874
    :cond_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 875
    sget v1, Lcom/tamsiree/rxui/R$id;->rtv_msg_tip:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;

    if-eqz v1, :cond_7

    .line 877
    sget v2, Lcom/tamsiree/rxui/R$id;->tv_tab_title:I

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 878
    iget-object v2, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTextPaint:Landroid/graphics/Paint;

    iget v3, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTextsize:F

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 879
    iget-object v2, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTextPaint:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    .line 880
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTextPaint:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->descent()F

    move-result v0

    iget-object v2, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTextPaint:Landroid/graphics/Paint;

    invoke-virtual {v2}, Landroid/graphics/Paint;->ascent()F

    move-result v2

    sub-float/2addr v0, v2

    .line 881
    invoke-virtual {v1}, Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 883
    iget v3, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIconHeight:F

    .line 885
    iget-boolean v4, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIconVisible:Z

    const/4 v5, 0x0

    if-eqz v4, :cond_2

    cmpg-float v4, v3, v5

    if-gtz v4, :cond_1

    .line 887
    iget-object v3, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    iget-object v4, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTabEntitys:Ljava/util/ArrayList;

    invoke-virtual {v4, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/tamsiree/rxui/view/tablayout/listener/TabLayoutModel;

    invoke-interface {p1}, Lcom/tamsiree/rxui/view/tablayout/listener/TabLayoutModel;->getTabSelectedIcon()I

    move-result p1

    invoke-virtual {v3, p1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result p1

    int-to-float v3, p1

    .line 889
    :cond_1
    iget v5, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIconMargin:F

    .line 892
    :cond_2
    iget p1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIconGravity:I

    const/16 v4, 0x30

    if-eq p1, v4, :cond_5

    const/16 v4, 0x50

    if-ne p1, v4, :cond_3

    goto :goto_1

    .line 896
    :cond_3
    invoke-virtual {p0, p2}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->dp2px(F)I

    move-result p1

    iput p1, v2, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 897
    iget p1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mHeight:I

    if-lez p1, :cond_4

    int-to-float p1, p1

    invoke-static {v0, v3}, Ljava/lang/Math;->max(FF)F

    move-result p2

    sub-float/2addr p1, p2

    float-to-int p1, p1

    div-int/lit8 p1, p1, 0x2

    invoke-virtual {p0, p3}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->dp2px(F)I

    move-result p2

    sub-int/2addr p1, p2

    goto :goto_0

    :cond_4
    invoke-virtual {p0, p3}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->dp2px(F)I

    move-result p1

    :goto_0
    iput p1, v2, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    goto :goto_3

    .line 893
    :cond_5
    :goto_1
    invoke-virtual {p0, p2}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->dp2px(F)I

    move-result p1

    iput p1, v2, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 894
    iget p1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mHeight:I

    if-lez p1, :cond_6

    int-to-float p1, p1

    sub-float/2addr p1, v0

    sub-float/2addr p1, v3

    sub-float/2addr p1, v5

    float-to-int p1, p1

    div-int/lit8 p1, p1, 0x2

    invoke-virtual {p0, p3}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->dp2px(F)I

    move-result p2

    sub-int/2addr p1, p2

    goto :goto_2

    :cond_6
    invoke-virtual {p0, p3}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->dp2px(F)I

    move-result p1

    :goto_2
    iput p1, v2, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 900
    :goto_3
    invoke-virtual {v1, v2}, Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_7
    return-void
.end method

.method public setOnTabSelectListener(Lcom/tamsiree/rxui/view/tablayout/listener/OnTabSelectListener;)V
    .locals 0

    .line 917
    iput-object p1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mListener:Lcom/tamsiree/rxui/view/tablayout/listener/OnTabSelectListener;

    return-void
.end method

.method public setTabData(Ljava/util/ArrayList;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/tamsiree/rxui/view/tablayout/listener/TabLayoutModel;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 212
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-eqz v0, :cond_0

    .line 216
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTabEntitys:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 217
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTabEntitys:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 219
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->notifyDataSetChanged()V

    return-void

    .line 213
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "TabEntitys can not be NULL or EMPTY !"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setTabData(Ljava/util/ArrayList;Landroidx/fragment/app/FragmentActivity;ILjava/util/ArrayList;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/tamsiree/rxui/view/tablayout/listener/TabLayoutModel;",
            ">;",
            "Landroidx/fragment/app/FragmentActivity;",
            "I",
            "Ljava/util/ArrayList<",
            "Landroidx/fragment/app/Fragment;",
            ">;)V"
        }
    .end annotation

    .line 226
    new-instance v0, Lcom/tamsiree/rxui/fragment/TFragmentManager;

    invoke-virtual {p2}, Landroidx/fragment/app/FragmentActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p2

    invoke-direct {v0, p2, p3, p4}, Lcom/tamsiree/rxui/fragment/TFragmentManager;-><init>(Landroidx/fragment/app/FragmentManager;ILjava/util/List;)V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTFragmentManager:Lcom/tamsiree/rxui/fragment/TFragmentManager;

    .line 227
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->setTabData(Ljava/util/ArrayList;)V

    return-void
.end method

.method public setTabPadding(F)V
    .locals 0

    .line 563
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->dp2px(F)I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTabPadding:F

    .line 564
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->updateTabStyles()V

    return-void
.end method

.method public setTabSpaceEqual(Z)V
    .locals 0

    .line 572
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTabSpaceEqual:Z

    .line 573
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->updateTabStyles()V

    return-void
.end method

.method public setTabWidth(F)V
    .locals 0

    .line 581
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->dp2px(F)I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTabWidth:F

    .line 582
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->updateTabStyles()V

    return-void
.end method

.method public setTextAllCaps(Z)V
    .locals 0

    .line 747
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTextAllCaps:Z

    .line 748
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->updateTabStyles()V

    return-void
.end method

.method public setTextBold(I)V
    .locals 0

    .line 738
    iput p1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTextBold:I

    .line 739
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->updateTabStyles()V

    return-void
.end method

.method public setTextSelectColor(I)V
    .locals 0

    .line 720
    iput p1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTextSelectColor:I

    .line 721
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->updateTabStyles()V

    return-void
.end method

.method public setTextUnselectColor(I)V
    .locals 0

    .line 729
    iput p1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTextUnselectColor:I

    .line 730
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->updateTabStyles()V

    return-void
.end method

.method public setTextsize(F)V
    .locals 0

    .line 711
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->sp2px(F)I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTextsize:F

    .line 712
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->updateTabStyles()V

    return-void
.end method

.method public setUnderlineColor(I)V
    .locals 0

    .line 666
    iput p1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mUnderlineColor:I

    .line 667
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->invalidate()V

    return-void
.end method

.method public setUnderlineGravity(I)V
    .locals 0

    .line 522
    iput p1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mUnderlineGravity:I

    .line 523
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->invalidate()V

    return-void
.end method

.method public setUnderlineHeight(F)V
    .locals 0

    .line 675
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->dp2px(F)I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mUnderlineHeight:F

    .line 676
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->invalidate()V

    return-void
.end method

.method public showDot(I)V
    .locals 1

    .line 847
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTabCount:I

    if-lt p1, v0, :cond_0

    add-int/lit8 p1, v0, -0x1

    :cond_0
    const/4 v0, 0x0

    .line 850
    invoke-virtual {p0, p1, v0}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->showMsg(II)V

    return-void
.end method

.method public showMsg(II)V
    .locals 3

    .line 817
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTabCount:I

    const/4 v1, 0x1

    if-lt p1, v0, :cond_0

    add-int/lit8 p1, v0, -0x1

    .line 821
    :cond_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mTabsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 822
    sget v2, Lcom/tamsiree/rxui/R$id;->rtv_msg_tip:I

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;

    if-eqz v0, :cond_5

    .line 824
    invoke-static {v0, p2}, Lcom/tamsiree/rxui/view/tablayout/tool/TLayoutMsgTool;->show(Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;I)V

    .line 826
    iget-object p2, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mInitSetMap:Landroid/util/SparseArray;

    invoke-virtual {p2, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p2

    if-eqz p2, :cond_1

    iget-object p2, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mInitSetMap:Landroid/util/SparseArray;

    invoke-virtual {p2, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    if-eqz p2, :cond_1

    goto :goto_3

    .line 830
    :cond_1
    iget-boolean p2, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIconVisible:Z

    if-nez p2, :cond_2

    const/high16 p2, 0x40000000    # 2.0f

    .line 831
    invoke-virtual {p0, p1, p2, p2}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->setMsgMargin(IFF)V

    goto :goto_2

    .line 833
    :cond_2
    iget p2, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mIconGravity:I

    const/4 v0, 0x3

    const/4 v2, 0x0

    if-eq p2, v0, :cond_4

    const/4 v0, 0x5

    if-ne p2, v0, :cond_3

    goto :goto_0

    :cond_3
    move p2, v2

    goto :goto_1

    :cond_4
    :goto_0
    const/high16 p2, 0x40800000    # 4.0f

    :goto_1
    invoke-virtual {p0, p1, v2, p2}, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->setMsgMargin(IFF)V

    .line 837
    :goto_2
    iget-object p2, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mInitSetMap:Landroid/util/SparseArray;

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {p2, p1, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    :cond_5
    :goto_3
    return-void
.end method

.method protected sp2px(F)I
    .locals 1

    .line 947
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TTabLayout;->mContext:Landroid/content/Context;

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
