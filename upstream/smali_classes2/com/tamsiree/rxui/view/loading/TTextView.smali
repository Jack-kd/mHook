.class public Lcom/tamsiree/rxui/view/loading/TTextView;
.super Landroidx/appcompat/widget/AppCompatTextView;
.source "TTextView.java"

# interfaces
.implements Lcom/tamsiree/rxui/view/loading/TLoadingView;


# instance fields
.field private darkerColorResource:I

.field private defaultColorResource:I

.field private loaderController:Lcom/tamsiree/rxui/view/loading/TLoadingManager;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 25
    invoke-direct {p0, p1}, Landroidx/appcompat/widget/AppCompatTextView;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    .line 26
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/loading/TTextView;->init(Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 30
    invoke-direct {p0, p1, p2}, Landroidx/appcompat/widget/AppCompatTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 31
    invoke-direct {p0, p2}, Lcom/tamsiree/rxui/view/loading/TTextView;->init(Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 35
    invoke-direct {p0, p1, p2, p3}, Landroidx/appcompat/widget/AppCompatTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 36
    invoke-direct {p0, p2}, Lcom/tamsiree/rxui/view/loading/TTextView;->init(Landroid/util/AttributeSet;)V

    return-void
.end method

.method private init(Landroid/util/AttributeSet;)V
    .locals 4

    .line 40
    new-instance v0, Lcom/tamsiree/rxui/view/loading/TLoadingManager;

    invoke-direct {v0, p0}, Lcom/tamsiree/rxui/view/loading/TLoadingManager;-><init>(Lcom/tamsiree/rxui/view/loading/TLoadingView;)V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/loading/TTextView;->loaderController:Lcom/tamsiree/rxui/view/loading/TLoadingManager;

    .line 41
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/loading/TTextView;->getContext()Landroid/content/Context;

    move-result-object v0

    sget-object v1, Lcom/tamsiree/rxui/R$styleable;->TLoadingView:[I

    const/4 v2, 0x0

    invoke-virtual {v0, p1, v1, v2, v2}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 42
    iget-object v0, p0, Lcom/tamsiree/rxui/view/loading/TTextView;->loaderController:Lcom/tamsiree/rxui/view/loading/TLoadingManager;

    sget v1, Lcom/tamsiree/rxui/R$styleable;->TLoadingView_width_weight:I

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {p1, v1, v3}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/tamsiree/rxui/view/loading/TLoadingManager;->setWidthWeight(F)V

    .line 43
    iget-object v0, p0, Lcom/tamsiree/rxui/view/loading/TTextView;->loaderController:Lcom/tamsiree/rxui/view/loading/TLoadingManager;

    sget v1, Lcom/tamsiree/rxui/R$styleable;->TLoadingView_height_weight:I

    invoke-virtual {p1, v1, v3}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/tamsiree/rxui/view/loading/TLoadingManager;->setHeightWeight(F)V

    .line 44
    iget-object v0, p0, Lcom/tamsiree/rxui/view/loading/TTextView;->loaderController:Lcom/tamsiree/rxui/view/loading/TLoadingManager;

    sget v1, Lcom/tamsiree/rxui/R$styleable;->TLoadingView_gradient:I

    invoke-virtual {p1, v1, v2}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/tamsiree/rxui/view/loading/TLoadingManager;->setUseGradient(Z)V

    .line 45
    iget-object v0, p0, Lcom/tamsiree/rxui/view/loading/TTextView;->loaderController:Lcom/tamsiree/rxui/view/loading/TLoadingManager;

    sget v1, Lcom/tamsiree/rxui/R$styleable;->TLoadingView_corners:I

    invoke-virtual {p1, v1, v2}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/tamsiree/rxui/view/loading/TLoadingManager;->setCorners(I)V

    .line 46
    sget v0, Lcom/tamsiree/rxui/R$styleable;->TLoadingView_TLoadingColor:I

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/loading/TTextView;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/tamsiree/rxui/R$color;->tloading_default_color:I

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/loading/TTextView;->defaultColorResource:I

    .line 47
    sget v0, Lcom/tamsiree/rxui/R$styleable;->TLoadingView_TLoadingColor:I

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/loading/TTextView;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/tamsiree/rxui/R$color;->tloading_darker_color:I

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/loading/TTextView;->darkerColorResource:I

    .line 48
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method


# virtual methods
.method protected onDetachedFromWindow()V
    .locals 1

    .line 98
    invoke-super {p0}, Landroidx/appcompat/widget/AppCompatTextView;->onDetachedFromWindow()V

    .line 99
    iget-object v0, p0, Lcom/tamsiree/rxui/view/loading/TTextView;->loaderController:Lcom/tamsiree/rxui/view/loading/TLoadingManager;

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/loading/TLoadingManager;->removeAnimatorUpdateListener()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 6

    .line 66
    invoke-super {p0, p1}, Landroidx/appcompat/widget/AppCompatTextView;->onDraw(Landroid/graphics/Canvas;)V

    .line 67
    iget-object v0, p0, Lcom/tamsiree/rxui/view/loading/TTextView;->loaderController:Lcom/tamsiree/rxui/view/loading/TLoadingManager;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/loading/TTextView;->getCompoundPaddingLeft()I

    move-result v1

    int-to-float v2, v1

    .line 68
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/loading/TTextView;->getCompoundPaddingTop()I

    move-result v1

    int-to-float v3, v1

    .line 69
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/loading/TTextView;->getCompoundPaddingRight()I

    move-result v1

    int-to-float v4, v1

    .line 70
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/loading/TTextView;->getCompoundPaddingBottom()I

    move-result v1

    int-to-float v5, v1

    move-object v1, p1

    .line 67
    invoke-virtual/range {v0 .. v5}, Lcom/tamsiree/rxui/view/loading/TLoadingManager;->onDraw(Landroid/graphics/Canvas;FFFF)V

    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 53
    invoke-super {p0, p1, p2, p3, p4}, Landroidx/appcompat/widget/AppCompatTextView;->onSizeChanged(IIII)V

    .line 54
    iget-object p1, p0, Lcom/tamsiree/rxui/view/loading/TTextView;->loaderController:Lcom/tamsiree/rxui/view/loading/TLoadingManager;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/loading/TLoadingManager;->onSizeChanged()V

    return-void
.end method

.method public resetLoader()V
    .locals 1

    .line 58
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/loading/TTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    .line 59
    invoke-super {p0, v0}, Landroidx/appcompat/widget/AppCompatTextView;->setText(Ljava/lang/CharSequence;)V

    .line 60
    iget-object v0, p0, Lcom/tamsiree/rxui/view/loading/TTextView;->loaderController:Lcom/tamsiree/rxui/view/loading/TLoadingManager;

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/loading/TLoadingManager;->startLoading()V

    :cond_0
    return-void
.end method

.method public setRectColor(Landroid/graphics/Paint;)V
    .locals 2

    .line 83
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/loading/TTextView;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 84
    invoke-virtual {v0}, Landroid/graphics/Typeface;->getStyle()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 85
    iget v0, p0, Lcom/tamsiree/rxui/view/loading/TTextView;->darkerColorResource:I

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    return-void

    .line 87
    :cond_0
    iget v0, p0, Lcom/tamsiree/rxui/view/loading/TTextView;->defaultColorResource:I

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method

.method public setText(Ljava/lang/CharSequence;Landroid/widget/TextView$BufferType;)V
    .locals 0

    .line 75
    invoke-super {p0, p1, p2}, Landroidx/appcompat/widget/AppCompatTextView;->setText(Ljava/lang/CharSequence;Landroid/widget/TextView$BufferType;)V

    .line 76
    iget-object p1, p0, Lcom/tamsiree/rxui/view/loading/TTextView;->loaderController:Lcom/tamsiree/rxui/view/loading/TLoadingManager;

    if-eqz p1, :cond_0

    .line 77
    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/loading/TLoadingManager;->stopLoading()V

    :cond_0
    return-void
.end method

.method public valueSet()Z
    .locals 1

    .line 93
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/loading/TTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method
