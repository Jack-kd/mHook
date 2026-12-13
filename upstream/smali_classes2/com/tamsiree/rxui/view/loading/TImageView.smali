.class public Lcom/tamsiree/rxui/view/loading/TImageView;
.super Landroidx/appcompat/widget/AppCompatImageView;
.source "TImageView.java"

# interfaces
.implements Lcom/tamsiree/rxui/view/loading/TLoadingView;


# instance fields
.field private defaultColorResource:I

.field private loaderController:Lcom/tamsiree/rxui/view/loading/TLoadingManager;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 24
    invoke-direct {p0, p1}, Landroidx/appcompat/widget/AppCompatImageView;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    .line 25
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/loading/TImageView;->init(Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 29
    invoke-direct {p0, p1, p2}, Landroidx/appcompat/widget/AppCompatImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 30
    invoke-direct {p0, p2}, Lcom/tamsiree/rxui/view/loading/TImageView;->init(Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 34
    invoke-direct {p0, p1, p2, p3}, Landroidx/appcompat/widget/AppCompatImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 35
    invoke-direct {p0, p2}, Lcom/tamsiree/rxui/view/loading/TImageView;->init(Landroid/util/AttributeSet;)V

    return-void
.end method

.method private init(Landroid/util/AttributeSet;)V
    .locals 3

    .line 39
    new-instance v0, Lcom/tamsiree/rxui/view/loading/TLoadingManager;

    invoke-direct {v0, p0}, Lcom/tamsiree/rxui/view/loading/TLoadingManager;-><init>(Lcom/tamsiree/rxui/view/loading/TLoadingView;)V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/loading/TImageView;->loaderController:Lcom/tamsiree/rxui/view/loading/TLoadingManager;

    .line 40
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/loading/TImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    sget-object v1, Lcom/tamsiree/rxui/R$styleable;->TLoadingView:[I

    const/4 v2, 0x0

    invoke-virtual {v0, p1, v1, v2, v2}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 41
    iget-object v0, p0, Lcom/tamsiree/rxui/view/loading/TImageView;->loaderController:Lcom/tamsiree/rxui/view/loading/TLoadingManager;

    sget v1, Lcom/tamsiree/rxui/R$styleable;->TLoadingView_gradient:I

    invoke-virtual {p1, v1, v2}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/tamsiree/rxui/view/loading/TLoadingManager;->setUseGradient(Z)V

    .line 42
    iget-object v0, p0, Lcom/tamsiree/rxui/view/loading/TImageView;->loaderController:Lcom/tamsiree/rxui/view/loading/TLoadingManager;

    sget v1, Lcom/tamsiree/rxui/R$styleable;->TLoadingView_corners:I

    invoke-virtual {p1, v1, v2}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/tamsiree/rxui/view/loading/TLoadingManager;->setCorners(I)V

    .line 43
    sget v0, Lcom/tamsiree/rxui/R$styleable;->TLoadingView_TLoadingColor:I

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/loading/TImageView;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/tamsiree/rxui/R$color;->tloading_default_color:I

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/loading/TImageView;->defaultColorResource:I

    .line 44
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method


# virtual methods
.method protected onDetachedFromWindow()V
    .locals 1

    .line 102
    invoke-super {p0}, Landroidx/appcompat/widget/AppCompatImageView;->onDetachedFromWindow()V

    .line 103
    iget-object v0, p0, Lcom/tamsiree/rxui/view/loading/TImageView;->loaderController:Lcom/tamsiree/rxui/view/loading/TLoadingManager;

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/loading/TLoadingManager;->removeAnimatorUpdateListener()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 1

    .line 62
    invoke-super {p0, p1}, Landroidx/appcompat/widget/AppCompatImageView;->onDraw(Landroid/graphics/Canvas;)V

    .line 63
    iget-object v0, p0, Lcom/tamsiree/rxui/view/loading/TImageView;->loaderController:Lcom/tamsiree/rxui/view/loading/TLoadingManager;

    invoke-virtual {v0, p1}, Lcom/tamsiree/rxui/view/loading/TLoadingManager;->onDraw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 56
    invoke-super {p0, p1, p2, p3, p4}, Landroidx/appcompat/widget/AppCompatImageView;->onSizeChanged(IIII)V

    .line 57
    iget-object p1, p0, Lcom/tamsiree/rxui/view/loading/TImageView;->loaderController:Lcom/tamsiree/rxui/view/loading/TLoadingManager;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/loading/TLoadingManager;->onSizeChanged()V

    return-void
.end method

.method public resetLoader()V
    .locals 1

    .line 48
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/loading/TImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 49
    invoke-super {p0, v0}, Landroidx/appcompat/widget/AppCompatImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 50
    iget-object v0, p0, Lcom/tamsiree/rxui/view/loading/TImageView;->loaderController:Lcom/tamsiree/rxui/view/loading/TLoadingManager;

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/loading/TLoadingManager;->startLoading()V

    :cond_0
    return-void
.end method

.method public setImageBitmap(Landroid/graphics/Bitmap;)V
    .locals 0

    .line 78
    invoke-super {p0, p1}, Landroidx/appcompat/widget/AppCompatImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 79
    iget-object p1, p0, Lcom/tamsiree/rxui/view/loading/TImageView;->loaderController:Lcom/tamsiree/rxui/view/loading/TLoadingManager;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/loading/TLoadingManager;->stopLoading()V

    return-void
.end method

.method public setImageDrawable(Landroid/graphics/drawable/Drawable;)V
    .locals 0

    .line 84
    invoke-super {p0, p1}, Landroidx/appcompat/widget/AppCompatImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 85
    iget-object p1, p0, Lcom/tamsiree/rxui/view/loading/TImageView;->loaderController:Lcom/tamsiree/rxui/view/loading/TLoadingManager;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/loading/TLoadingManager;->stopLoading()V

    return-void
.end method

.method public setImageIcon(Landroid/graphics/drawable/Icon;)V
    .locals 0

    .line 90
    invoke-super {p0, p1}, Landroidx/appcompat/widget/AppCompatImageView;->setImageIcon(Landroid/graphics/drawable/Icon;)V

    .line 91
    iget-object p1, p0, Lcom/tamsiree/rxui/view/loading/TImageView;->loaderController:Lcom/tamsiree/rxui/view/loading/TLoadingManager;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/loading/TLoadingManager;->stopLoading()V

    return-void
.end method

.method public setImageResource(I)V
    .locals 0

    .line 96
    invoke-super {p0, p1}, Landroidx/appcompat/widget/AppCompatImageView;->setImageResource(I)V

    .line 97
    iget-object p1, p0, Lcom/tamsiree/rxui/view/loading/TImageView;->loaderController:Lcom/tamsiree/rxui/view/loading/TLoadingManager;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/loading/TLoadingManager;->stopLoading()V

    return-void
.end method

.method public setRectColor(Landroid/graphics/Paint;)V
    .locals 1

    .line 68
    iget v0, p0, Lcom/tamsiree/rxui/view/loading/TImageView;->defaultColorResource:I

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method

.method public valueSet()Z
    .locals 1

    .line 73
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/loading/TImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method
