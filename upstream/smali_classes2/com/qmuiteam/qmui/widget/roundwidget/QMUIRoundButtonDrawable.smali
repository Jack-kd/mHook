.class public Lcom/qmuiteam/qmui/widget/roundwidget/QMUIRoundButtonDrawable;
.super Landroid/graphics/drawable/GradientDrawable;
.source "QMUIRoundButtonDrawable.java"


# instance fields
.field private mFillColors:Landroid/content/res/ColorStateList;

.field private mRadiusAdjustBounds:Z

.field private mStrokeColors:Landroid/content/res/ColorStateList;

.field private mStrokeWidth:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 40
    invoke-direct {p0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v0, 0x1

    .line 45
    iput-boolean v0, p0, Lcom/qmuiteam/qmui/widget/roundwidget/QMUIRoundButtonDrawable;->mRadiusAdjustBounds:Z

    const/4 v0, 0x0

    .line 47
    iput v0, p0, Lcom/qmuiteam/qmui/widget/roundwidget/QMUIRoundButtonDrawable;->mStrokeWidth:I

    return-void
.end method

.method public static fromAttributeSet(Landroid/content/Context;Landroid/util/AttributeSet;I)Lcom/qmuiteam/qmui/widget/roundwidget/QMUIRoundButtonDrawable;
    .locals 8

    .line 139
    sget-object v0, Lcom/qmuiteam/qmui/R$styleable;->QMUIRoundButton:[I

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v0, p2, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p0

    .line 140
    sget p1, Lcom/qmuiteam/qmui/R$styleable;->QMUIRoundButton_qmui_backgroundColor:I

    invoke-virtual {p0, p1}, Landroid/content/res/TypedArray;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object p1

    .line 141
    sget p2, Lcom/qmuiteam/qmui/R$styleable;->QMUIRoundButton_qmui_borderColor:I

    invoke-virtual {p0, p2}, Landroid/content/res/TypedArray;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object p2

    .line 142
    sget v0, Lcom/qmuiteam/qmui/R$styleable;->QMUIRoundButton_qmui_borderWidth:I

    invoke-virtual {p0, v0, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v0

    .line 143
    sget v2, Lcom/qmuiteam/qmui/R$styleable;->QMUIRoundButton_qmui_isRadiusAdjustBounds:I

    invoke-virtual {p0, v2, v1}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v2

    .line 144
    sget v3, Lcom/qmuiteam/qmui/R$styleable;->QMUIRoundButton_qmui_radius:I

    invoke-virtual {p0, v3, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v3

    .line 145
    sget v4, Lcom/qmuiteam/qmui/R$styleable;->QMUIRoundButton_qmui_radiusTopLeft:I

    invoke-virtual {p0, v4, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v4

    .line 146
    sget v5, Lcom/qmuiteam/qmui/R$styleable;->QMUIRoundButton_qmui_radiusTopRight:I

    invoke-virtual {p0, v5, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v5

    .line 147
    sget v6, Lcom/qmuiteam/qmui/R$styleable;->QMUIRoundButton_qmui_radiusBottomLeft:I

    invoke-virtual {p0, v6, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v6

    .line 148
    sget v7, Lcom/qmuiteam/qmui/R$styleable;->QMUIRoundButton_qmui_radiusBottomRight:I

    invoke-virtual {p0, v7, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v7

    .line 149
    invoke-virtual {p0}, Landroid/content/res/TypedArray;->recycle()V

    .line 151
    new-instance p0, Lcom/qmuiteam/qmui/widget/roundwidget/QMUIRoundButtonDrawable;

    invoke-direct {p0}, Lcom/qmuiteam/qmui/widget/roundwidget/QMUIRoundButtonDrawable;-><init>()V

    .line 152
    invoke-virtual {p0, p1}, Lcom/qmuiteam/qmui/widget/roundwidget/QMUIRoundButtonDrawable;->setBgData(Landroid/content/res/ColorStateList;)V

    .line 153
    invoke-virtual {p0, v0, p2}, Lcom/qmuiteam/qmui/widget/roundwidget/QMUIRoundButtonDrawable;->setStrokeData(ILandroid/content/res/ColorStateList;)V

    if-gtz v4, :cond_2

    if-gtz v5, :cond_2

    if-gtz v6, :cond_2

    if-lez v7, :cond_0

    goto :goto_0

    :cond_0
    int-to-float p1, v3

    .line 164
    invoke-virtual {p0, p1}, Lcom/qmuiteam/qmui/widget/roundwidget/QMUIRoundButtonDrawable;->setCornerRadius(F)V

    if-lez v3, :cond_1

    goto :goto_1

    :cond_1
    move v1, v2

    goto :goto_1

    :cond_2
    :goto_0
    int-to-float p1, v4

    int-to-float p2, v5

    int-to-float v0, v7

    int-to-float v2, v6

    const/16 v3, 0x8

    .line 155
    new-array v3, v3, [F

    aput p1, v3, v1

    const/4 v4, 0x1

    aput p1, v3, v4

    const/4 p1, 0x2

    aput p2, v3, p1

    const/4 p1, 0x3

    aput p2, v3, p1

    const/4 p1, 0x4

    aput v0, v3, p1

    const/4 p1, 0x5

    aput v0, v3, p1

    const/4 p1, 0x6

    aput v2, v3, p1

    const/4 p1, 0x7

    aput v2, v3, p1

    .line 161
    invoke-virtual {p0, v3}, Lcom/qmuiteam/qmui/widget/roundwidget/QMUIRoundButtonDrawable;->setCornerRadii([F)V

    .line 169
    :goto_1
    invoke-virtual {p0, v1}, Lcom/qmuiteam/qmui/widget/roundwidget/QMUIRoundButtonDrawable;->setIsRadiusAdjustBounds(Z)V

    return-object p0
.end method

.method private hasNativeStateListAPI()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method


# virtual methods
.method public getStrokeWidth()I
    .locals 1

    .line 88
    iget v0, p0, Lcom/qmuiteam/qmui/widget/roundwidget/QMUIRoundButtonDrawable;->mStrokeWidth:I

    return v0
.end method

.method public isStateful()Z
    .locals 1

    .line 124
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/roundwidget/QMUIRoundButtonDrawable;->mFillColors:Landroid/content/res/ColorStateList;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/content/res/ColorStateList;->isStateful()Z

    move-result v0

    if-nez v0, :cond_2

    :cond_0
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/roundwidget/QMUIRoundButtonDrawable;->mStrokeColors:Landroid/content/res/ColorStateList;

    if-eqz v0, :cond_1

    .line 125
    invoke-virtual {v0}, Landroid/content/res/ColorStateList;->isStateful()Z

    move-result v0

    if-nez v0, :cond_2

    .line 126
    :cond_1
    invoke-super {p0}, Landroid/graphics/drawable/GradientDrawable;->isStateful()Z

    move-result v0

    if-eqz v0, :cond_3

    :cond_2
    const/4 v0, 0x1

    return v0

    :cond_3
    const/4 v0, 0x0

    return v0
.end method

.method protected onBoundsChange(Landroid/graphics/Rect;)V
    .locals 1

    .line 131
    invoke-super {p0, p1}, Landroid/graphics/drawable/GradientDrawable;->onBoundsChange(Landroid/graphics/Rect;)V

    .line 132
    iget-boolean v0, p0, Lcom/qmuiteam/qmui/widget/roundwidget/QMUIRoundButtonDrawable;->mRadiusAdjustBounds:Z

    if-eqz v0, :cond_0

    .line 134
    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result p1

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    div-int/lit8 p1, p1, 0x2

    int-to-float p1, p1

    invoke-virtual {p0, p1}, Lcom/qmuiteam/qmui/widget/roundwidget/QMUIRoundButtonDrawable;->setCornerRadius(F)V

    :cond_0
    return-void
.end method

.method protected onStateChange([I)Z
    .locals 4

    .line 108
    invoke-super {p0, p1}, Landroid/graphics/drawable/GradientDrawable;->onStateChange([I)Z

    move-result v0

    .line 109
    iget-object v1, p0, Lcom/qmuiteam/qmui/widget/roundwidget/QMUIRoundButtonDrawable;->mFillColors:Landroid/content/res/ColorStateList;

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_0

    .line 110
    invoke-virtual {v1, p1, v3}, Landroid/content/res/ColorStateList;->getColorForState([II)I

    move-result v0

    .line 111
    invoke-virtual {p0, v0}, Lcom/qmuiteam/qmui/widget/roundwidget/QMUIRoundButtonDrawable;->setColor(I)V

    move v0, v2

    .line 114
    :cond_0
    iget-object v1, p0, Lcom/qmuiteam/qmui/widget/roundwidget/QMUIRoundButtonDrawable;->mStrokeColors:Landroid/content/res/ColorStateList;

    if-eqz v1, :cond_1

    .line 115
    invoke-virtual {v1, p1, v3}, Landroid/content/res/ColorStateList;->getColorForState([II)I

    move-result p1

    .line 116
    iget v0, p0, Lcom/qmuiteam/qmui/widget/roundwidget/QMUIRoundButtonDrawable;->mStrokeWidth:I

    invoke-virtual {p0, v0, p1}, Lcom/qmuiteam/qmui/widget/roundwidget/QMUIRoundButtonDrawable;->setStroke(II)V

    return v2

    :cond_1
    return v0
.end method

.method public setBgData(Landroid/content/res/ColorStateList;)V
    .locals 2

    .line 54
    invoke-direct {p0}, Lcom/qmuiteam/qmui/widget/roundwidget/QMUIRoundButtonDrawable;->hasNativeStateListAPI()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 55
    invoke-super {p0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(Landroid/content/res/ColorStateList;)V

    return-void

    .line 57
    :cond_0
    iput-object p1, p0, Lcom/qmuiteam/qmui/widget/roundwidget/QMUIRoundButtonDrawable;->mFillColors:Landroid/content/res/ColorStateList;

    const/4 v0, 0x0

    if-nez p1, :cond_1

    goto :goto_0

    .line 62
    :cond_1
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/roundwidget/QMUIRoundButtonDrawable;->getState()[I

    move-result-object v1

    invoke-virtual {p1, v1, v0}, Landroid/content/res/ColorStateList;->getColorForState([II)I

    move-result v0

    .line 64
    :goto_0
    invoke-virtual {p0, v0}, Lcom/qmuiteam/qmui/widget/roundwidget/QMUIRoundButtonDrawable;->setColor(I)V

    return-void
.end method

.method public setIsRadiusAdjustBounds(Z)V
    .locals 0

    .line 103
    iput-boolean p1, p0, Lcom/qmuiteam/qmui/widget/roundwidget/QMUIRoundButtonDrawable;->mRadiusAdjustBounds:Z

    return-void
.end method

.method public setStrokeColors(Landroid/content/res/ColorStateList;)V
    .locals 1

    .line 92
    iget v0, p0, Lcom/qmuiteam/qmui/widget/roundwidget/QMUIRoundButtonDrawable;->mStrokeWidth:I

    invoke-virtual {p0, v0, p1}, Lcom/qmuiteam/qmui/widget/roundwidget/QMUIRoundButtonDrawable;->setStrokeData(ILandroid/content/res/ColorStateList;)V

    return-void
.end method

.method public setStrokeData(ILandroid/content/res/ColorStateList;)V
    .locals 2

    .line 72
    iput p1, p0, Lcom/qmuiteam/qmui/widget/roundwidget/QMUIRoundButtonDrawable;->mStrokeWidth:I

    .line 73
    iput-object p2, p0, Lcom/qmuiteam/qmui/widget/roundwidget/QMUIRoundButtonDrawable;->mStrokeColors:Landroid/content/res/ColorStateList;

    .line 74
    invoke-direct {p0}, Lcom/qmuiteam/qmui/widget/roundwidget/QMUIRoundButtonDrawable;->hasNativeStateListAPI()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 75
    invoke-super {p0, p1, p2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(ILandroid/content/res/ColorStateList;)V

    return-void

    :cond_0
    const/4 v0, 0x0

    if-nez p2, :cond_1

    goto :goto_0

    .line 81
    :cond_1
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/roundwidget/QMUIRoundButtonDrawable;->getState()[I

    move-result-object v1

    invoke-virtual {p2, v1, v0}, Landroid/content/res/ColorStateList;->getColorForState([II)I

    move-result v0

    .line 83
    :goto_0
    invoke-virtual {p0, p1, v0}, Lcom/qmuiteam/qmui/widget/roundwidget/QMUIRoundButtonDrawable;->setStroke(II)V

    return-void
.end method
