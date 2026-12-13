.class public Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView;
.super Landroid/widget/FrameLayout;
.source "RxShapeLoadingView.java"


# static fields
.field private static final ANIMATION_DURATION:I = 0x1f4

.field private static mDistance:F = 200.0f


# instance fields
.field public factor:F

.field private mAnimatorSet:Landroid/animation/AnimatorSet;

.field private mFreeFallRunnable:Ljava/lang/Runnable;

.field private mIndicationIm:Landroid/widget/ImageView;

.field private mLoadText:Ljava/lang/String;

.field private mLoadTextView:Landroid/widget/TextView;

.field private mRxShapeView:Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;

.field private mTextAppearance:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 45
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    .line 110
    iput-object p1, p0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView;->mAnimatorSet:Landroid/animation/AnimatorSet;

    .line 112
    new-instance p1, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView$1;

    invoke-direct {p1, p0}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView$1;-><init>(Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView;)V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView;->mFreeFallRunnable:Ljava/lang/Runnable;

    const p1, 0x3f99999a    # 1.2f

    .line 229
    iput p1, p0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView;->factor:F

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 49
    invoke-direct {p0, p1, p2, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 v0, 0x0

    .line 110
    iput-object v0, p0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView;->mAnimatorSet:Landroid/animation/AnimatorSet;

    .line 112
    new-instance v0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView$1;

    invoke-direct {v0, p0}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView$1;-><init>(Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView;)V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView;->mFreeFallRunnable:Ljava/lang/Runnable;

    const v0, 0x3f99999a    # 1.2f

    .line 229
    iput v0, p0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView;->factor:F

    .line 50
    invoke-direct {p0, p1, p2}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView;->init(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 65
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p3, 0x0

    .line 110
    iput-object p3, p0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView;->mAnimatorSet:Landroid/animation/AnimatorSet;

    .line 112
    new-instance p3, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView$1;

    invoke-direct {p3, p0}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView$1;-><init>(Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView;)V

    iput-object p3, p0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView;->mFreeFallRunnable:Ljava/lang/Runnable;

    const p3, 0x3f99999a    # 1.2f

    .line 229
    iput p3, p0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView;->factor:F

    .line 66
    invoke-direct {p0, p1, p2}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView;->init(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method static synthetic access$000(Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView;)Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView;->mRxShapeView:Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;

    return-object p0
.end method

.method private init(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 56
    sget-object v0, Lcom/tamsiree/rxui/R$styleable;->RxShapeLoadingView:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 57
    sget p2, Lcom/tamsiree/rxui/R$styleable;->RxShapeLoadingView_loadingText:I

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView;->mLoadText:Ljava/lang/String;

    .line 58
    sget p2, Lcom/tamsiree/rxui/R$styleable;->RxShapeLoadingView_loadingTextAppearance:I

    const/4 v0, -0x1

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView;->mTextAppearance:I

    .line 60
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method

.method private startLoading(J)V
    .locals 2

    .line 120
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView;->mAnimatorSet:Landroid/animation/AnimatorSet;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 123
    :cond_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView;->mFreeFallRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView;->removeCallbacks(Ljava/lang/Runnable;)Z

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-lez v0, :cond_1

    .line 125
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView;->mFreeFallRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0, v0, p1, p2}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 127
    :cond_1
    iget-object p1, p0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView;->mFreeFallRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private stopLoading()V
    .locals 1

    .line 132
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView;->mAnimatorSet:Landroid/animation/AnimatorSet;

    if-eqz v0, :cond_1

    .line 133
    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 134
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView;->mAnimatorSet:Landroid/animation/AnimatorSet;

    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->cancel()V

    :cond_0
    const/4 v0, 0x0

    .line 136
    iput-object v0, p0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView;->mAnimatorSet:Landroid/animation/AnimatorSet;

    .line 138
    :cond_1
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView;->mFreeFallRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView;->removeCallbacks(Ljava/lang/Runnable;)Z

    return-void
.end method


# virtual methods
.method public dip2px(F)I
    .locals 1

    .line 76
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView;->getContext()Landroid/content/Context;

    move-result-object v0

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

.method public freeFall()V
    .locals 9

    .line 236
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView;->mRxShapeView:Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;

    const/4 v1, 0x2

    new-array v2, v1, [F

    const/4 v3, 0x0

    const/4 v4, 0x0

    aput v4, v2, v3

    sget v4, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView;->mDistance:F

    const/4 v5, 0x1

    aput v4, v2, v5

    const-string v4, "translationY"

    invoke-static {v0, v4, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 237
    iget-object v2, p0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView;->mIndicationIm:Landroid/widget/ImageView;

    new-array v4, v1, [F

    fill-array-data v4, :array_0

    const-string v6, "scaleX"

    invoke-static {v2, v6, v4}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v2

    const-wide/16 v6, 0x1f4

    .line 240
    invoke-virtual {v0, v6, v7}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 241
    new-instance v4, Landroid/view/animation/AccelerateInterpolator;

    iget v8, p0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView;->factor:F

    invoke-direct {v4, v8}, Landroid/view/animation/AccelerateInterpolator;-><init>(F)V

    invoke-virtual {v0, v4}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 242
    new-instance v4, Landroid/animation/AnimatorSet;

    invoke-direct {v4}, Landroid/animation/AnimatorSet;-><init>()V

    .line 243
    invoke-virtual {v4, v6, v7}, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;

    .line 244
    new-array v1, v1, [Landroid/animation/Animator;

    aput-object v0, v1, v3

    aput-object v2, v1, v5

    invoke-virtual {v4, v1}, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V

    .line 245
    new-instance v0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView$3;

    invoke-direct {v0, p0}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView$3;-><init>(Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView;)V

    invoke-virtual {v4, v0}, Landroid/animation/AnimatorSet;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 269
    invoke-virtual {v4}, Landroid/animation/AnimatorSet;->start()V

    return-void

    nop

    :array_0
    .array-data 4
        0x3f800000    # 1.0f
        0x3e4ccccd    # 0.2f
    .end array-data
.end method

.method protected onFinishInflate()V
    .locals 5

    .line 83
    invoke-super {p0}, Landroid/widget/FrameLayout;->onFinishInflate()V

    .line 85
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/tamsiree/rxui/R$layout;->dialog_shape_loading_view1:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const/high16 v1, 0x42580000    # 54.0f

    .line 87
    invoke-virtual {p0, v1}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView;->dip2px(F)I

    move-result v1

    int-to-float v1, v1

    sput v1, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView;->mDistance:F

    .line 89
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v2, 0x11

    .line 91
    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 93
    sget v2, Lcom/tamsiree/rxui/R$id;->shapeLoadingView:I

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;

    iput-object v2, p0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView;->mRxShapeView:Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;

    .line 95
    sget v2, Lcom/tamsiree/rxui/R$id;->indication:I

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    iput-object v2, p0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView;->mIndicationIm:Landroid/widget/ImageView;

    .line 96
    sget v2, Lcom/tamsiree/rxui/R$id;->promptTV:I

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, p0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView;->mLoadTextView:Landroid/widget/TextView;

    .line 98
    iget v3, p0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView;->mTextAppearance:I

    const/4 v4, -0x1

    if-eq v3, v4, :cond_0

    .line 99
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView;->getContext()Landroid/content/Context;

    move-result-object v3

    iget v4, p0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView;->mTextAppearance:I

    invoke-virtual {v2, v3, v4}, Landroid/widget/TextView;->setTextAppearance(Landroid/content/Context;I)V

    .line 101
    :cond_0
    iget-object v2, p0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView;->mLoadText:Ljava/lang/String;

    invoke-virtual {p0, v2}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView;->setLoadingText(Ljava/lang/CharSequence;)V

    .line 103
    invoke-virtual {p0, v0, v1}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-wide/16 v0, 0xc8

    .line 106
    invoke-direct {p0, v0, v1}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView;->startLoading(J)V

    return-void
.end method

.method public setLoadingText(Ljava/lang/CharSequence;)V
    .locals 2

    .line 154
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 155
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView;->mLoadTextView:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0

    .line 157
    :cond_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView;->mLoadTextView:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 160
    :goto_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView;->mLoadTextView:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setVisibility(I)V
    .locals 2

    .line 143
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    if-nez p1, :cond_0

    const-wide/16 v0, 0xc8

    .line 145
    invoke-direct {p0, v0, v1}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView;->startLoading(J)V

    return-void

    .line 147
    :cond_0
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView;->stopLoading()V

    return-void
.end method

.method public upThrow()V
    .locals 11

    .line 168
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView;->mRxShapeView:Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;

    const/4 v1, 0x2

    new-array v2, v1, [F

    sget v3, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView;->mDistance:F

    const/4 v4, 0x0

    aput v3, v2, v4

    const/4 v3, 0x1

    const/4 v5, 0x0

    aput v5, v2, v3

    const-string v5, "translationY"

    invoke-static {v0, v5, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 169
    iget-object v2, p0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView;->mIndicationIm:Landroid/widget/ImageView;

    new-array v5, v1, [F

    fill-array-data v5, :array_0

    const-string v6, "scaleX"

    invoke-static {v2, v6, v5}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v2

    .line 173
    sget-object v5, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView$4;->$SwitchMap$com$tamsiree$rxui$view$dialog$shapeloadingview$RxShapeView$Shape:[I

    iget-object v6, p0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView;->mRxShapeView:Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;

    invoke-virtual {v6}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->getShape()Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView$Shape;

    move-result-object v6

    invoke-virtual {v6}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView$Shape;->ordinal()I

    move-result v6

    aget v5, v5, v6

    const/4 v6, 0x3

    const-string v7, "rotation"

    if-eq v5, v3, :cond_2

    if-eq v5, v1, :cond_1

    if-eq v5, v6, :cond_0

    const/4 v5, 0x0

    goto :goto_0

    .line 186
    :cond_0
    iget-object v5, p0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView;->mRxShapeView:Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;

    new-array v8, v1, [F

    fill-array-data v8, :array_1

    invoke-static {v5, v7, v8}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v5

    goto :goto_0

    .line 181
    :cond_1
    iget-object v5, p0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView;->mRxShapeView:Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;

    new-array v8, v1, [F

    fill-array-data v8, :array_2

    invoke-static {v5, v7, v8}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v5

    goto :goto_0

    .line 177
    :cond_2
    iget-object v5, p0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView;->mRxShapeView:Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;

    new-array v8, v1, [F

    fill-array-data v8, :array_3

    invoke-static {v5, v7, v8}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v5

    :goto_0
    const-wide/16 v7, 0x1f4

    .line 192
    invoke-virtual {v0, v7, v8}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 193
    invoke-virtual {v5, v7, v8}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 194
    new-instance v9, Landroid/view/animation/DecelerateInterpolator;

    iget v10, p0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView;->factor:F

    invoke-direct {v9, v10}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    invoke-virtual {v0, v9}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 195
    new-instance v9, Landroid/view/animation/DecelerateInterpolator;

    iget v10, p0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView;->factor:F

    invoke-direct {v9, v10}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    invoke-virtual {v5, v9}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 196
    new-instance v9, Landroid/animation/AnimatorSet;

    invoke-direct {v9}, Landroid/animation/AnimatorSet;-><init>()V

    .line 197
    invoke-virtual {v9, v7, v8}, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;

    .line 198
    new-array v6, v6, [Landroid/animation/Animator;

    aput-object v0, v6, v4

    aput-object v5, v6, v3

    aput-object v2, v6, v1

    invoke-virtual {v9, v6}, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V

    .line 201
    new-instance v0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView$2;

    invoke-direct {v0, p0}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView$2;-><init>(Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView;)V

    invoke-virtual {v9, v0}, Landroid/animation/AnimatorSet;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 224
    invoke-virtual {v9}, Landroid/animation/AnimatorSet;->start()V

    return-void

    :array_0
    .array-data 4
        0x3e4ccccd    # 0.2f
        0x3f800000    # 1.0f
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x43340000    # 180.0f
    .end array-data

    :array_2
    .array-data 4
        0x0
        0x43340000    # 180.0f
    .end array-data

    :array_3
    .array-data 4
        0x0
        -0x3d100000    # -120.0f
    .end array-data
.end method
