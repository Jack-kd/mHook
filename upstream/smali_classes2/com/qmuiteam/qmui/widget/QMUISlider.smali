.class public Lcom/qmuiteam/qmui/widget/QMUISlider;
.super Landroid/widget/FrameLayout;
.source "QMUISlider.java"

# interfaces
.implements Lcom/qmuiteam/qmui/skin/defaultAttr/IQMUISkinDefaultAttrProvider;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/qmuiteam/qmui/widget/QMUISlider$DefaultThumbView;,
        Lcom/qmuiteam/qmui/widget/QMUISlider$DefaultCallback;,
        Lcom/qmuiteam/qmui/widget/QMUISlider$Callback;,
        Lcom/qmuiteam/qmui/widget/QMUISlider$IThumbView;
    }
.end annotation


# static fields
.field private static sDefaultSkinAttrs:Landroidx/collection/SimpleArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/collection/SimpleArrayMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private mBarHeight:I

.field private mBarNormalColor:I

.field private mBarPaint:Landroid/graphics/Paint;

.field private mBarProgressColor:I

.field private mCallback:Lcom/qmuiteam/qmui/widget/QMUISlider$Callback;

.field private mClickToChangeProgress:Z

.field private mConstraintThumbInMoving:Z

.field private mCurrentProgress:I

.field private mDownTouchX:I

.field private mIsMoving:Z

.field private mIsThumbTouched:Z

.field private mLastTouchX:I

.field private mTempRect:Landroid/graphics/RectF;

.field private mThumbView:Lcom/qmuiteam/qmui/widget/QMUISlider$IThumbView;

.field private mThumbViewOffsetHelper:Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;

.field private mTickCount:I

.field private mTouchSlop:I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 70
    new-instance v0, Landroidx/collection/SimpleArrayMap;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Landroidx/collection/SimpleArrayMap;-><init>(I)V

    sput-object v0, Lcom/qmuiteam/qmui/widget/QMUISlider;->sDefaultSkinAttrs:Landroidx/collection/SimpleArrayMap;

    .line 71
    sget v1, Lcom/qmuiteam/qmui/R$attr;->qmui_skin_support_slider_bar_bg_color:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "background"

    invoke-virtual {v0, v2, v1}, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 72
    sget-object v0, Lcom/qmuiteam/qmui/widget/QMUISlider;->sDefaultSkinAttrs:Landroidx/collection/SimpleArrayMap;

    sget v1, Lcom/qmuiteam/qmui/R$attr;->qmui_skin_support_slider_bar_progress_color:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "progressColor"

    invoke-virtual {v0, v2, v1}, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 77
    invoke-direct {p0, p1, v0}, Lcom/qmuiteam/qmui/widget/QMUISlider;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 81
    sget v0, Lcom/qmuiteam/qmui/R$attr;->QMUISliderStyle:I

    invoke-direct {p0, p1, p2, v0}, Lcom/qmuiteam/qmui/widget/QMUISlider;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 7

    .line 85
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 v0, 0x1

    .line 51
    iput-boolean v0, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mConstraintThumbInMoving:Z

    const/4 v1, 0x0

    .line 57
    iput v1, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mCurrentProgress:I

    .line 58
    iput-boolean v1, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mClickToChangeProgress:Z

    .line 60
    iput v1, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mDownTouchX:I

    .line 61
    iput v1, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mLastTouchX:I

    .line 62
    iput-boolean v1, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mIsThumbTouched:Z

    .line 63
    iput-boolean v1, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mIsMoving:Z

    .line 65
    new-instance v2, Landroid/graphics/RectF;

    invoke-direct {v2}, Landroid/graphics/RectF;-><init>()V

    iput-object v2, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mTempRect:Landroid/graphics/RectF;

    .line 86
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUISlider;->getContext()Landroid/content/Context;

    move-result-object v2

    sget-object v3, Lcom/qmuiteam/qmui/R$styleable;->QMUISlider:[I

    invoke-virtual {v2, p2, v3, p3, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p2

    .line 88
    sget p3, Lcom/qmuiteam/qmui/R$styleable;->QMUISlider_qmui_slider_bar_height:I

    const/4 v2, 0x2

    .line 89
    invoke-static {p1, v2}, Lcom/qmuiteam/qmui/util/QMUIDisplayHelper;->dp2px(Landroid/content/Context;I)I

    move-result v3

    .line 88
    invoke-virtual {p2, p3, v3}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p3

    iput p3, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mBarHeight:I

    .line 90
    sget p3, Lcom/qmuiteam/qmui/R$styleable;->QMUISlider_qmui_slider_bar_normal_color:I

    const/4 v3, -0x1

    invoke-virtual {p2, p3, v3}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p3

    iput p3, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mBarNormalColor:I

    .line 91
    sget p3, Lcom/qmuiteam/qmui/R$styleable;->QMUISlider_qmui_slider_bar_progress_color:I

    const v3, -0xffff01

    invoke-virtual {p2, p3, v3}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p3

    iput p3, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mBarProgressColor:I

    .line 92
    sget p3, Lcom/qmuiteam/qmui/R$styleable;->QMUISlider_qmui_slider_bar_tick_count:I

    const/16 v3, 0x64

    invoke-virtual {p2, p3, v3}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p3

    iput p3, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mTickCount:I

    .line 93
    sget p3, Lcom/qmuiteam/qmui/R$styleable;->QMUISlider_qmui_slider_bar_constraint_thumb_in_moving:I

    invoke-virtual {p2, p3, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p3

    iput-boolean p3, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mConstraintThumbInMoving:Z

    .line 94
    sget p3, Lcom/qmuiteam/qmui/R$styleable;->QMUISlider_qmui_slider_bar_thumb_size_size:I

    .line 96
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUISlider;->getContext()Landroid/content/Context;

    move-result-object v3

    const/16 v4, 0x18

    invoke-static {v3, v4}, Lcom/qmuiteam/qmui/util/QMUIDisplayHelper;->dp2px(Landroid/content/Context;I)I

    move-result v3

    .line 94
    invoke-virtual {p2, p3, v3}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p3

    .line 98
    sget v3, Lcom/qmuiteam/qmui/R$styleable;->QMUISlider_qmui_slider_bar_thumb_style_attr:I

    invoke-virtual {p2, v3}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 100
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUISlider;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const-string v5, "attr"

    .line 101
    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v6

    .line 100
    invoke-virtual {v4, v3, v5, v6}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    goto :goto_0

    :cond_0
    move v3, v1

    .line 104
    :goto_0
    sget v4, Lcom/qmuiteam/qmui/R$styleable;->QMUISlider_qmui_slider_bar_use_clip_children_by_developer:I

    invoke-virtual {p2, v4, v1}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v4

    if-nez v4, :cond_1

    .line 107
    sget v4, Lcom/qmuiteam/qmui/R$styleable;->QMUISlider_qmui_slider_bar_padding_hor_for_thumb_shadow:I

    invoke-virtual {p2, v4, v1}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result v4

    .line 109
    sget v5, Lcom/qmuiteam/qmui/R$styleable;->QMUISlider_qmui_slider_bar_padding_ver_for_thumb_shadow:I

    invoke-virtual {p2, v5, v1}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result v5

    .line 111
    invoke-virtual {p0, v4, v5, v4, v5}, Lcom/qmuiteam/qmui/widget/QMUISlider;->setPadding(IIII)V

    .line 113
    :cond_1
    invoke-virtual {p2}, Landroid/content/res/TypedArray;->recycle()V

    .line 114
    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2}, Landroid/graphics/Paint;-><init>()V

    iput-object p2, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mBarPaint:Landroid/graphics/Paint;

    .line 115
    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 116
    iget-object p2, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mBarPaint:Landroid/graphics/Paint;

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 117
    invoke-static {p1, v2}, Lcom/qmuiteam/qmui/util/QMUIDisplayHelper;->dp2px(Landroid/content/Context;I)I

    move-result p2

    iput p2, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mTouchSlop:I

    .line 118
    invoke-virtual {p0, v1}, Lcom/qmuiteam/qmui/widget/QMUISlider;->setWillNotDraw(Z)V

    .line 119
    invoke-virtual {p0, v1}, Lcom/qmuiteam/qmui/widget/QMUISlider;->setClipToPadding(Z)V

    .line 120
    invoke-virtual {p0, v1}, Lcom/qmuiteam/qmui/widget/QMUISlider;->setClipChildren(Z)V

    .line 121
    invoke-virtual {p0, p1, p3, v3}, Lcom/qmuiteam/qmui/widget/QMUISlider;->onCreateThumbView(Landroid/content/Context;II)Lcom/qmuiteam/qmui/widget/QMUISlider$IThumbView;

    move-result-object p1

    .line 122
    instance-of p2, p1, Landroid/view/View;

    if-eqz p2, :cond_2

    .line 125
    iput-object p1, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mThumbView:Lcom/qmuiteam/qmui/widget/QMUISlider$IThumbView;

    .line 126
    move-object p2, p1

    check-cast p2, Landroid/view/View;

    .line 127
    new-instance p3, Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;

    invoke-direct {p3, p2}, Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;-><init>(Landroid/view/View;)V

    iput-object p3, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mThumbViewOffsetHelper:Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;

    .line 128
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUISlider;->onCreateThumbLayoutParams()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object p3

    invoke-virtual {p0, p2, p3}, Lcom/qmuiteam/qmui/widget/QMUISlider;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 129
    iget p2, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mCurrentProgress:I

    iget p3, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mTickCount:I

    invoke-interface {p1, p2, p3}, Lcom/qmuiteam/qmui/widget/QMUISlider$IThumbView;->render(II)V

    return-void

    .line 123
    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "thumbView must be a instance of View"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private calculateByThumbPosition()V
    .locals 4

    .line 378
    invoke-direct {p0}, Lcom/qmuiteam/qmui/widget/QMUISlider;->convertThumbToView()Landroid/view/View;

    move-result-object v0

    .line 379
    iget-object v1, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mThumbViewOffsetHelper:Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;

    invoke-virtual {v1}, Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;->getLeftAndRightOffset()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x3f800000    # 1.0f

    mul-float/2addr v1, v2

    .line 380
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUISlider;->getWidth()I

    move-result v2

    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUISlider;->getPaddingLeft()I

    move-result v3

    sub-int/2addr v2, v3

    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUISlider;->getPaddingRight()I

    move-result v3

    sub-int/2addr v2, v3

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    sub-int/2addr v2, v0

    int-to-float v0, v2

    div-float/2addr v1, v0

    .line 381
    iget v0, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mTickCount:I

    int-to-float v2, v0

    mul-float/2addr v2, v1

    const/high16 v1, 0x3f000000    # 0.5f

    add-float/2addr v2, v1

    float-to-int v1, v2

    const/4 v2, 0x0

    invoke-static {v1, v2, v0}, Lcom/qmuiteam/qmui/util/QMUILangHelper;->constrain(III)I

    move-result v0

    invoke-direct {p0, v0}, Lcom/qmuiteam/qmui/widget/QMUISlider;->safeSetCurrentProgress(I)V

    return-void
.end method

.method private checkTouch(II)V
    .locals 5

    .line 291
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUISlider;->getPaddingLeft()I

    move-result v0

    sub-int v0, p1, v0

    int-to-float v1, p2

    .line 292
    iget v2, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mTickCount:I

    int-to-float v2, v2

    div-float/2addr v1, v2

    int-to-float v0, v0

    const/high16 v2, 0x40000000    # 2.0f

    div-float v2, v1, v2

    cmpg-float v3, v0, v2

    if-gtz v3, :cond_0

    .line 294
    iget-object p1, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mThumbViewOffsetHelper:Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;->setLeftAndRightOffset(I)Z

    .line 295
    invoke-direct {p0, p2}, Lcom/qmuiteam/qmui/widget/QMUISlider;->safeSetCurrentProgress(I)V

    return-void

    :cond_0
    int-to-float p1, p1

    .line 296
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUISlider;->getWidth()I

    move-result v3

    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUISlider;->getPaddingRight()I

    move-result v4

    sub-int/2addr v3, v4

    int-to-float v3, v3

    sub-float/2addr v3, v2

    cmpl-float p1, p1, v3

    if-ltz p1, :cond_1

    .line 297
    iget-object p1, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mThumbViewOffsetHelper:Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;

    invoke-virtual {p1, p2}, Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;->setLeftAndRightOffset(I)Z

    .line 298
    iget p1, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mTickCount:I

    invoke-direct {p0, p1}, Lcom/qmuiteam/qmui/widget/QMUISlider;->safeSetCurrentProgress(I)V

    return-void

    .line 300
    :cond_1
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUISlider;->getWidth()I

    move-result p1

    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUISlider;->getPaddingLeft()I

    move-result p2

    sub-int/2addr p1, p2

    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUISlider;->getPaddingLeft()I

    move-result p2

    sub-int/2addr p1, p2

    int-to-float p1, p1

    div-float/2addr v0, p1

    .line 301
    iget p1, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mTickCount:I

    int-to-float p1, p1

    mul-float/2addr p1, v0

    const/high16 p2, 0x3f000000    # 0.5f

    add-float/2addr p1, p2

    float-to-int p1, p1

    .line 302
    iget-object p2, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mThumbViewOffsetHelper:Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;

    int-to-float v0, p1

    mul-float/2addr v0, v1

    float-to-int v0, v0

    invoke-virtual {p2, v0}, Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;->setLeftAndRightOffset(I)Z

    .line 303
    invoke-direct {p0, p1}, Lcom/qmuiteam/qmui/widget/QMUISlider;->safeSetCurrentProgress(I)V

    return-void
.end method

.method private convertThumbToView()Landroid/view/View;
    .locals 1

    .line 399
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mThumbView:Lcom/qmuiteam/qmui/widget/QMUISlider$IThumbView;

    check-cast v0, Landroid/view/View;

    return-object v0
.end method

.method private getMaxThumbOffset()I
    .locals 2

    .line 414
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUISlider;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUISlider;->getPaddingLeft()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUISlider;->getPaddingRight()I

    move-result v1

    sub-int/2addr v0, v1

    iget-object v1, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mThumbView:Lcom/qmuiteam/qmui/widget/QMUISlider$IThumbView;

    .line 415
    invoke-interface {v1}, Lcom/qmuiteam/qmui/widget/QMUISlider$IThumbView;->getLeftRightMargin()I

    move-result v1

    mul-int/lit8 v1, v1, 0x2

    sub-int/2addr v0, v1

    .line 416
    invoke-direct {p0}, Lcom/qmuiteam/qmui/widget/QMUISlider;->convertThumbToView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v1

    sub-int/2addr v0, v1

    return v0
.end method

.method private isThumbTouched(FF)Z
    .locals 1

    .line 403
    invoke-direct {p0}, Lcom/qmuiteam/qmui/widget/QMUISlider;->convertThumbToView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {p0, v0, p1, p2}, Lcom/qmuiteam/qmui/widget/QMUISlider;->isThumbViewTouched(Landroid/view/View;FF)Z

    move-result p1

    return p1
.end method

.method private safeSetCurrentProgress(I)V
    .locals 2

    .line 169
    iput p1, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mCurrentProgress:I

    .line 170
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mThumbView:Lcom/qmuiteam/qmui/widget/QMUISlider$IThumbView;

    iget v1, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mTickCount:I

    invoke-interface {v0, p1, v1}, Lcom/qmuiteam/qmui/widget/QMUISlider$IThumbView;->render(II)V

    return-void
.end method


# virtual methods
.method protected drawRect(Landroid/graphics/Canvas;Landroid/graphics/RectF;ILandroid/graphics/Paint;Z)V
    .locals 0

    .line 343
    div-int/lit8 p3, p3, 0x2

    int-to-float p3, p3

    .line 344
    invoke-virtual {p1, p2, p3, p3, p4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method protected drawTick(Landroid/graphics/Canvas;IIIIFLandroid/graphics/Paint;II)V
    .locals 0

    return-void
.end method

.method public getCurrentProgress()I
    .locals 1

    .line 150
    iget v0, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mCurrentProgress:I

    return v0
.end method

.method public getDefaultSkinAttrs()Landroidx/collection/SimpleArrayMap;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroidx/collection/SimpleArrayMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 429
    sget-object v0, Lcom/qmuiteam/qmui/widget/QMUISlider;->sDefaultSkinAttrs:Landroidx/collection/SimpleArrayMap;

    return-object v0
.end method

.method public getTickCount()I
    .locals 1

    .line 161
    iget v0, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mTickCount:I

    return v0
.end method

.method protected isThumbViewTouched(Landroid/view/View;FF)Z
    .locals 1

    .line 407
    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    .line 408
    invoke-virtual {p1}, Landroid/view/View;->getLeft()I

    move-result v0

    int-to-float v0, v0

    cmpg-float v0, v0, p2

    if-gtz v0, :cond_0

    invoke-virtual {p1}, Landroid/view/View;->getRight()I

    move-result v0

    int-to-float v0, v0

    cmpl-float p2, v0, p2

    if-ltz p2, :cond_0

    .line 409
    invoke-virtual {p1}, Landroid/view/View;->getTop()I

    move-result p2

    int-to-float p2, p2

    cmpg-float p2, p2, p3

    if-gtz p2, :cond_0

    invoke-virtual {p1}, Landroid/view/View;->getBottom()I

    move-result p1

    int-to-float p1, p1

    cmpl-float p1, p1, p3

    if-ltz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method protected onCreateThumbLayoutParams()Landroid/widget/FrameLayout$LayoutParams;
    .locals 2

    .line 394
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    return-object v0
.end method

.method protected onCreateThumbView(Landroid/content/Context;II)Lcom/qmuiteam/qmui/widget/QMUISlider$IThumbView;
    .locals 1

    .line 390
    new-instance v0, Lcom/qmuiteam/qmui/widget/QMUISlider$DefaultThumbView;

    invoke-direct {v0, p1, p2, p3}, Lcom/qmuiteam/qmui/widget/QMUISlider$DefaultThumbView;-><init>(Landroid/content/Context;II)V

    return-object v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 11

    .line 314
    invoke-super/range {p0 .. p1}, Landroid/widget/FrameLayout;->onDraw(Landroid/graphics/Canvas;)V

    .line 315
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUISlider;->getPaddingLeft()I

    move-result v6

    .line 316
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUISlider;->getWidth()I

    move-result v1

    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUISlider;->getPaddingRight()I

    move-result v2

    sub-int v7, v1, v2

    .line 317
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUISlider;->getPaddingTop()I

    move-result v1

    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUISlider;->getHeight()I

    move-result v2

    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUISlider;->getPaddingTop()I

    move-result v3

    sub-int/2addr v2, v3

    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUISlider;->getPaddingBottom()I

    move-result v3

    sub-int/2addr v2, v3

    iget v3, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mBarHeight:I

    sub-int/2addr v2, v3

    div-int/lit8 v2, v2, 0x2

    add-int/2addr v1, v2

    add-int/2addr v3, v1

    .line 319
    iget-object v2, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mBarPaint:Landroid/graphics/Paint;

    iget v4, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mBarNormalColor:I

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 320
    iget-object v2, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mTempRect:Landroid/graphics/RectF;

    int-to-float v8, v6

    int-to-float v9, v1

    int-to-float v1, v7

    int-to-float v10, v3

    invoke-virtual {v2, v8, v9, v1, v10}, Landroid/graphics/RectF;->set(FFFF)V

    .line 321
    iget-object v2, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mTempRect:Landroid/graphics/RectF;

    iget v3, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mBarHeight:I

    iget-object v4, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mBarPaint:Landroid/graphics/Paint;

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-virtual/range {v0 .. v5}, Lcom/qmuiteam/qmui/widget/QMUISlider;->drawRect(Landroid/graphics/Canvas;Landroid/graphics/RectF;ILandroid/graphics/Paint;Z)V

    .line 323
    invoke-direct {p0}, Lcom/qmuiteam/qmui/widget/QMUISlider;->getMaxThumbOffset()I

    move-result v1

    int-to-float v1, v1

    iget v2, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mTickCount:I

    int-to-float v2, v2

    div-float/2addr v1, v2

    .line 324
    iget v2, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mCurrentProgress:I

    int-to-float v2, v2

    mul-float/2addr v1, v2

    float-to-int v1, v1

    .line 325
    iget-object v2, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mBarPaint:Landroid/graphics/Paint;

    iget v3, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mBarProgressColor:I

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 327
    invoke-direct {p0}, Lcom/qmuiteam/qmui/widget/QMUISlider;->convertThumbToView()Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 328
    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v3

    if-nez v3, :cond_1

    .line 329
    iget-boolean v3, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mIsMoving:Z

    if-nez v3, :cond_0

    .line 330
    iget-object v3, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mThumbViewOffsetHelper:Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;

    invoke-virtual {v3, v1}, Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;->setLeftAndRightOffset(I)Z

    .line 332
    :cond_0
    iget-object v1, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mTempRect:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/view/View;->getRight()I

    move-result v3

    invoke-virtual {v2}, Landroid/view/View;->getLeft()I

    move-result v2

    add-int/2addr v3, v2

    int-to-float v2, v3

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    invoke-virtual {v1, v8, v9, v2, v10}, Landroid/graphics/RectF;->set(FFFF)V

    .line 333
    iget-object v2, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mTempRect:Landroid/graphics/RectF;

    iget v3, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mBarHeight:I

    iget-object v4, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mBarPaint:Landroid/graphics/Paint;

    const/4 v5, 0x1

    move-object v0, p0

    move-object v1, p1

    invoke-virtual/range {v0 .. v5}, Lcom/qmuiteam/qmui/widget/QMUISlider;->drawRect(Landroid/graphics/Canvas;Landroid/graphics/RectF;ILandroid/graphics/Paint;Z)V

    goto :goto_0

    .line 335
    :cond_1
    iget-object v2, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mTempRect:Landroid/graphics/RectF;

    add-int/2addr v1, v6

    int-to-float v1, v1

    invoke-virtual {v2, v8, v9, v1, v10}, Landroid/graphics/RectF;->set(FFFF)V

    .line 336
    iget-object v2, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mTempRect:Landroid/graphics/RectF;

    iget v3, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mBarHeight:I

    iget-object v4, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mBarPaint:Landroid/graphics/Paint;

    const/4 v5, 0x1

    move-object v0, p0

    move-object v1, p1

    invoke-virtual/range {v0 .. v5}, Lcom/qmuiteam/qmui/widget/QMUISlider;->drawRect(Landroid/graphics/Canvas;Landroid/graphics/RectF;ILandroid/graphics/Paint;Z)V

    .line 339
    :goto_0
    iget v2, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mCurrentProgress:I

    iget v3, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mTickCount:I

    iget-object v1, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mTempRect:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerY()F

    move-result v1

    move v5, v7

    iget-object v7, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mBarPaint:Landroid/graphics/Paint;

    iget v8, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mBarNormalColor:I

    iget v9, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mBarProgressColor:I

    move-object v0, p0

    move v4, v6

    move v6, v1

    move-object v1, p1

    invoke-virtual/range {v0 .. v9}, Lcom/qmuiteam/qmui/widget/QMUISlider;->drawTick(Landroid/graphics/Canvas;IIIIFLandroid/graphics/Paint;II)V

    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 0

    const/4 p1, 0x1

    return p1
.end method

.method protected onLayout(ZIIII)V
    .locals 3

    .line 184
    invoke-direct {p0}, Lcom/qmuiteam/qmui/widget/QMUISlider;->convertThumbToView()Landroid/view/View;

    move-result-object p1

    .line 185
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUISlider;->getPaddingTop()I

    move-result p2

    .line 186
    invoke-virtual {p1}, Landroid/view/View;->getMeasuredHeight()I

    move-result p4

    .line 187
    invoke-virtual {p1}, Landroid/view/View;->getMeasuredWidth()I

    move-result v0

    .line 188
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUISlider;->getPaddingLeft()I

    move-result v1

    iget-object v2, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mThumbView:Lcom/qmuiteam/qmui/widget/QMUISlider$IThumbView;

    invoke-interface {v2}, Lcom/qmuiteam/qmui/widget/QMUISlider$IThumbView;->getLeftRightMargin()I

    move-result v2

    add-int/2addr v1, v2

    sub-int/2addr p5, p3

    sub-int/2addr p5, p2

    .line 190
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUISlider;->getPaddingBottom()I

    move-result p3

    sub-int/2addr p5, p3

    invoke-virtual {p1}, Landroid/view/View;->getMeasuredHeight()I

    move-result p3

    sub-int/2addr p5, p3

    div-int/lit8 p5, p5, 0x2

    add-int/2addr p2, p5

    add-int/2addr v0, v1

    add-int/2addr p4, p2

    .line 191
    invoke-virtual {p1, v1, p2, v0, p4}, Landroid/view/View;->layout(IIII)V

    .line 192
    iget-object p1, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mThumbViewOffsetHelper:Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;

    invoke-virtual {p1}, Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;->onViewLayout()V

    return-void
.end method

.method protected onMeasure(II)V
    .locals 1

    .line 175
    invoke-super {p0, p1, p2}, Landroid/widget/FrameLayout;->onMeasure(II)V

    .line 176
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUISlider;->getMeasuredHeight()I

    move-result p2

    iget v0, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mBarHeight:I

    if-ge p2, v0, :cond_0

    .line 178
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUISlider;->getPaddingTop()I

    move-result p2

    add-int/2addr v0, p2

    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUISlider;->getPaddingBottom()I

    move-result p2

    add-int/2addr v0, p2

    const/high16 p2, 0x40000000    # 2.0f

    .line 177
    invoke-static {v0, p2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    invoke-super {p0, p1, p2}, Landroid/widget/FrameLayout;->onMeasure(II)V

    :cond_0
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 6

    .line 202
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUISlider;->isEnabled()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 206
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v2, 0x1

    if-nez v0, :cond_2

    .line 208
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mDownTouchX:I

    .line 209
    iput v0, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mLastTouchX:I

    .line 210
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-direct {p0, v0, p1}, Lcom/qmuiteam/qmui/widget/QMUISlider;->isThumbTouched(FF)Z

    move-result p1

    iput-boolean p1, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mIsThumbTouched:Z

    if-eqz p1, :cond_1

    .line 212
    iget-object p1, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mThumbView:Lcom/qmuiteam/qmui/widget/QMUISlider$IThumbView;

    invoke-interface {p1, v2}, Lcom/qmuiteam/qmui/widget/QMUISlider$IThumbView;->setPress(Z)V

    .line 214
    :cond_1
    iget-object p1, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mCallback:Lcom/qmuiteam/qmui/widget/QMUISlider$Callback;

    if-eqz p1, :cond_d

    .line 215
    iget v0, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mCurrentProgress:I

    iget v1, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mTickCount:I

    iget-boolean v3, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mIsThumbTouched:Z

    invoke-interface {p1, p0, v0, v1, v3}, Lcom/qmuiteam/qmui/widget/QMUISlider$Callback;->onTouchDown(Lcom/qmuiteam/qmui/widget/QMUISlider;IIZ)V

    goto/16 :goto_3

    :cond_2
    const/4 v3, 0x2

    if-ne v0, v3, :cond_8

    .line 219
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    float-to-int p1, p1

    .line 220
    iget v0, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mLastTouchX:I

    sub-int v0, p1, v0

    .line 221
    iput p1, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mLastTouchX:I

    .line 222
    iget-boolean v3, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mIsMoving:Z

    if-nez v3, :cond_5

    iget-boolean v3, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mIsThumbTouched:Z

    if-eqz v3, :cond_5

    .line 223
    iget v3, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mDownTouchX:I

    sub-int v3, p1, v3

    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v3

    iget v4, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mTouchSlop:I

    if-le v3, v4, :cond_5

    .line 224
    iput-boolean v2, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mIsMoving:Z

    .line 225
    iget-object v3, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mCallback:Lcom/qmuiteam/qmui/widget/QMUISlider$Callback;

    if-eqz v3, :cond_3

    .line 226
    iget v4, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mCurrentProgress:I

    iget v5, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mTickCount:I

    invoke-interface {v3, p0, v4, v5}, Lcom/qmuiteam/qmui/widget/QMUISlider$Callback;->onStartMoving(Lcom/qmuiteam/qmui/widget/QMUISlider;II)V

    :cond_3
    if-lez v0, :cond_4

    .line 229
    iget v3, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mTouchSlop:I

    sub-int/2addr v0, v3

    goto :goto_0

    .line 231
    :cond_4
    iget v3, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mTouchSlop:I

    add-int/2addr v0, v3

    .line 236
    :cond_5
    :goto_0
    iget-boolean v3, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mIsMoving:Z

    if-eqz v3, :cond_d

    .line 237
    invoke-static {p0, v2}, Lcom/qmuiteam/qmui/util/QMUIViewHelper;->safeRequestDisallowInterceptTouchEvent(Landroid/view/View;Z)V

    .line 238
    invoke-direct {p0}, Lcom/qmuiteam/qmui/widget/QMUISlider;->getMaxThumbOffset()I

    move-result v3

    .line 240
    iget v4, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mCurrentProgress:I

    .line 241
    iget-boolean v5, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mConstraintThumbInMoving:Z

    if-eqz v5, :cond_6

    .line 242
    invoke-direct {p0, p1, v3}, Lcom/qmuiteam/qmui/widget/QMUISlider;->checkTouch(II)V

    goto :goto_1

    .line 244
    :cond_6
    iget-object p1, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mThumbViewOffsetHelper:Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;

    .line 246
    invoke-virtual {p1}, Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;->getLeftAndRightOffset()I

    move-result v5

    add-int/2addr v5, v0

    .line 245
    invoke-static {v5, v1, v3}, Lcom/qmuiteam/qmui/util/QMUILangHelper;->constrain(III)I

    move-result v0

    .line 244
    invoke-virtual {p1, v0}, Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;->setLeftAndRightOffset(I)Z

    .line 250
    invoke-direct {p0}, Lcom/qmuiteam/qmui/widget/QMUISlider;->calculateByThumbPosition()V

    .line 252
    :goto_1
    iget-object p1, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mCallback:Lcom/qmuiteam/qmui/widget/QMUISlider$Callback;

    if-eqz p1, :cond_7

    iget v0, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mCurrentProgress:I

    if-eq v4, v0, :cond_7

    .line 253
    iget v1, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mTickCount:I

    invoke-interface {p1, p0, v0, v1, v2}, Lcom/qmuiteam/qmui/widget/QMUISlider$Callback;->onProgressChange(Lcom/qmuiteam/qmui/widget/QMUISlider;IIZ)V

    .line 255
    :cond_7
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUISlider;->invalidate()V

    goto :goto_3

    :cond_8
    if-eq v0, v2, :cond_9

    const/4 v3, 0x3

    if-ne v0, v3, :cond_d

    :cond_9
    const/4 v3, -0x1

    .line 259
    iput v3, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mLastTouchX:I

    .line 260
    invoke-static {p0, v1}, Lcom/qmuiteam/qmui/util/QMUIViewHelper;->safeRequestDisallowInterceptTouchEvent(Landroid/view/View;Z)V

    .line 261
    iget-boolean v3, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mIsMoving:Z

    if-eqz v3, :cond_a

    .line 262
    iput-boolean v1, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mIsMoving:Z

    .line 263
    iget-object v3, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mCallback:Lcom/qmuiteam/qmui/widget/QMUISlider$Callback;

    if-eqz v3, :cond_a

    .line 264
    iget v4, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mCurrentProgress:I

    iget v5, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mTickCount:I

    invoke-interface {v3, p0, v4, v5}, Lcom/qmuiteam/qmui/widget/QMUISlider$Callback;->onStopMoving(Lcom/qmuiteam/qmui/widget/QMUISlider;II)V

    .line 268
    :cond_a
    iget-boolean v3, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mIsThumbTouched:Z

    if-eqz v3, :cond_b

    .line 269
    iput-boolean v1, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mIsThumbTouched:Z

    .line 270
    iget-object p1, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mThumbView:Lcom/qmuiteam/qmui/widget/QMUISlider$IThumbView;

    invoke-interface {p1, v1}, Lcom/qmuiteam/qmui/widget/QMUISlider$IThumbView;->setPress(Z)V

    goto :goto_2

    :cond_b
    if-ne v0, v2, :cond_c

    .line 271
    iget-boolean v0, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mClickToChangeProgress:Z

    if-eqz v0, :cond_c

    .line 272
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    float-to-int p1, p1

    .line 273
    iget v0, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mDownTouchX:I

    sub-int v0, p1, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    iget v1, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mTouchSlop:I

    if-ge v0, v1, :cond_c

    .line 274
    iget v0, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mCurrentProgress:I

    .line 275
    invoke-direct {p0}, Lcom/qmuiteam/qmui/widget/QMUISlider;->getMaxThumbOffset()I

    move-result v1

    invoke-direct {p0, p1, v1}, Lcom/qmuiteam/qmui/widget/QMUISlider;->checkTouch(II)V

    .line 276
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUISlider;->invalidate()V

    .line 277
    iget-object p1, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mCallback:Lcom/qmuiteam/qmui/widget/QMUISlider$Callback;

    if-eqz p1, :cond_c

    iget v1, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mCurrentProgress:I

    if-eq v0, v1, :cond_c

    .line 278
    iget v0, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mTickCount:I

    invoke-interface {p1, p0, v1, v0, v2}, Lcom/qmuiteam/qmui/widget/QMUISlider$Callback;->onProgressChange(Lcom/qmuiteam/qmui/widget/QMUISlider;IIZ)V

    .line 282
    :cond_c
    :goto_2
    iget-object p1, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mCallback:Lcom/qmuiteam/qmui/widget/QMUISlider$Callback;

    if-eqz p1, :cond_d

    .line 283
    iget v0, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mCurrentProgress:I

    iget v1, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mTickCount:I

    invoke-interface {p1, p0, v0, v1}, Lcom/qmuiteam/qmui/widget/QMUISlider$Callback;->onTouchUp(Lcom/qmuiteam/qmui/widget/QMUISlider;II)V

    :cond_d
    :goto_3
    return v2
.end method

.method public setBarHeight(I)V
    .locals 1

    .line 353
    iget v0, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mBarHeight:I

    if-eq v0, p1, :cond_0

    .line 354
    iput p1, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mBarHeight:I

    .line 355
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUISlider;->requestLayout()V

    :cond_0
    return-void
.end method

.method public setBarNormalColor(I)V
    .locals 1

    .line 360
    iget v0, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mBarNormalColor:I

    if-eq v0, p1, :cond_0

    .line 361
    iput p1, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mBarNormalColor:I

    .line 362
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUISlider;->invalidate()V

    :cond_0
    return-void
.end method

.method public setBarProgressColor(I)V
    .locals 1

    .line 367
    iget v0, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mBarProgressColor:I

    if-eq v0, p1, :cond_0

    .line 368
    iput p1, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mBarProgressColor:I

    .line 369
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUISlider;->invalidate()V

    :cond_0
    return-void
.end method

.method public setCallback(Lcom/qmuiteam/qmui/widget/QMUISlider$Callback;)V
    .locals 0

    .line 133
    iput-object p1, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mCallback:Lcom/qmuiteam/qmui/widget/QMUISlider$Callback;

    return-void
.end method

.method public setClickToChangeProgress(Z)V
    .locals 0

    .line 309
    iput-boolean p1, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mClickToChangeProgress:Z

    return-void
.end method

.method public setConstraintThumbInMoving(Z)V
    .locals 0

    .line 374
    iput-boolean p1, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mConstraintThumbInMoving:Z

    return-void
.end method

.method public setCurrentProgress(I)V
    .locals 3

    .line 137
    iget-boolean v0, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mIsMoving:Z

    if-nez v0, :cond_1

    .line 138
    iget v0, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mTickCount:I

    const/4 v1, 0x0

    invoke-static {p1, v1, v0}, Lcom/qmuiteam/qmui/util/QMUILangHelper;->constrain(III)I

    move-result p1

    .line 139
    iget v0, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mCurrentProgress:I

    if-eq v0, p1, :cond_1

    .line 140
    invoke-direct {p0, p1}, Lcom/qmuiteam/qmui/widget/QMUISlider;->safeSetCurrentProgress(I)V

    .line 141
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mCallback:Lcom/qmuiteam/qmui/widget/QMUISlider$Callback;

    if-eqz v0, :cond_0

    .line 142
    iget v2, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mTickCount:I

    invoke-interface {v0, p0, p1, v2, v1}, Lcom/qmuiteam/qmui/widget/QMUISlider$Callback;->onProgressChange(Lcom/qmuiteam/qmui/widget/QMUISlider;IIZ)V

    .line 144
    :cond_0
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUISlider;->invalidate()V

    :cond_1
    return-void
.end method

.method public setThumbSkin(Lcom/qmuiteam/qmui/skin/QMUISkinValueBuilder;)V
    .locals 1

    .line 165
    invoke-direct {p0}, Lcom/qmuiteam/qmui/widget/QMUISlider;->convertThumbToView()Landroid/view/View;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/qmuiteam/qmui/skin/QMUISkinHelper;->setSkinValue(Landroid/view/View;Lcom/qmuiteam/qmui/skin/QMUISkinValueBuilder;)V

    return-void
.end method

.method public setTickCount(I)V
    .locals 1

    .line 154
    iget v0, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mTickCount:I

    if-eq v0, p1, :cond_0

    .line 155
    iput p1, p0, Lcom/qmuiteam/qmui/widget/QMUISlider;->mTickCount:I

    .line 156
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUISlider;->invalidate()V

    :cond_0
    return-void
.end method
