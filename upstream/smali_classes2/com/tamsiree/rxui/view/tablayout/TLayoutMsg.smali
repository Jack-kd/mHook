.class public Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;
.super Landroid/widget/TextView;
.source "TLayoutMsg.java"


# instance fields
.field private backgroundColor:I

.field private context:Landroid/content/Context;

.field private cornerRadius:I

.field private gd_background:Landroid/graphics/drawable/GradientDrawable;

.field private isRadiusHalfHeight:Z

.field private isWidthHeightEqual:Z

.field private strokeColor:I

.field private strokeWidth:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 31
    invoke-direct {p0, p1, v0}, Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 35
    invoke-direct {p0, p1, p2, v0}, Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 39
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 22
    new-instance p3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    iput-object p3, p0, Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;->gd_background:Landroid/graphics/drawable/GradientDrawable;

    .line 40
    iput-object p1, p0, Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;->context:Landroid/content/Context;

    .line 41
    invoke-direct {p0, p1, p2}, Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;->obtainAttributes(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method private obtainAttributes(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 45
    sget-object v0, Lcom/tamsiree/rxui/R$styleable;->MsgView:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 46
    sget p2, Lcom/tamsiree/rxui/R$styleable;->MsgView_mv_backgroundColor:I

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;->backgroundColor:I

    .line 47
    sget p2, Lcom/tamsiree/rxui/R$styleable;->MsgView_mv_cornerRadius:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;->cornerRadius:I

    .line 48
    sget p2, Lcom/tamsiree/rxui/R$styleable;->MsgView_mv_strokeWidth:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;->strokeWidth:I

    .line 49
    sget p2, Lcom/tamsiree/rxui/R$styleable;->MsgView_mv_strokeColor:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;->strokeColor:I

    .line 50
    sget p2, Lcom/tamsiree/rxui/R$styleable;->MsgView_mv_isRadiusHalfHeight:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    iput-boolean p2, p0, Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;->isRadiusHalfHeight:Z

    .line 51
    sget p2, Lcom/tamsiree/rxui/R$styleable;->MsgView_mv_isWidthHeightEqual:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    iput-boolean p2, p0, Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;->isWidthHeightEqual:Z

    .line 53
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method

.method private setDrawable(Landroid/graphics/drawable/GradientDrawable;II)V
    .locals 0

    .line 143
    invoke-virtual {p1, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 144
    iget p2, p0, Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;->cornerRadius:I

    int-to-float p2, p2

    invoke-virtual {p1, p2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 145
    iget p2, p0, Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;->strokeWidth:I

    invoke-virtual {p1, p2, p3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    return-void
.end method


# virtual methods
.method protected dp2px(F)I
    .locals 1

    .line 133
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;->context:Landroid/content/Context;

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

.method public getBackgroundColor()I
    .locals 1

    .line 89
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;->backgroundColor:I

    return v0
.end method

.method public getCornerRadius()I
    .locals 1

    .line 98
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;->cornerRadius:I

    return v0
.end method

.method public getStrokeColor()I
    .locals 1

    .line 116
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;->strokeColor:I

    return v0
.end method

.method public getStrokeWidth()I
    .locals 1

    .line 107
    iget v0, p0, Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;->strokeWidth:I

    return v0
.end method

.method public isRadiusHalfHeight()Z
    .locals 1

    .line 125
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;->isRadiusHalfHeight:Z

    return v0
.end method

.method public isWidthHeightEqual()Z
    .locals 1

    .line 129
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;->isWidthHeightEqual:Z

    return v0
.end method

.method protected onLayout(ZIIII)V
    .locals 0

    .line 70
    invoke-super/range {p0 .. p5}, Landroid/widget/TextView;->onLayout(ZIIII)V

    move-object p1, p0

    .line 71
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;->isRadiusHalfHeight()Z

    move-result p2

    if-eqz p2, :cond_0

    .line 72
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;->getHeight()I

    move-result p2

    div-int/lit8 p2, p2, 0x2

    invoke-virtual {p0, p2}, Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;->setCornerRadius(I)V

    return-void

    .line 74
    :cond_0
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;->setBgSelector()V

    return-void
.end method

.method protected onMeasure(II)V
    .locals 1

    .line 58
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;->isWidthHeightEqual()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;->getWidth()I

    move-result v0

    if-lez v0, :cond_0

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;->getHeight()I

    move-result v0

    if-lez v0, :cond_0

    .line 59
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;->getWidth()I

    move-result p1

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;->getHeight()I

    move-result p2

    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    const/high16 p2, 0x40000000    # 2.0f

    .line 60
    invoke-static {p1, p2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p1

    .line 61
    invoke-super {p0, p1, p1}, Landroid/widget/TextView;->onMeasure(II)V

    return-void

    .line 65
    :cond_0
    invoke-super {p0, p1, p2}, Landroid/widget/TextView;->onMeasure(II)V

    return-void
.end method

.method public setBackgroundColor(I)V
    .locals 0

    .line 93
    iput p1, p0, Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;->backgroundColor:I

    .line 94
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;->setBgSelector()V

    return-void
.end method

.method public setBgSelector()V
    .locals 4

    .line 149
    new-instance v0, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    .line 151
    iget-object v1, p0, Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;->gd_background:Landroid/graphics/drawable/GradientDrawable;

    iget v2, p0, Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;->backgroundColor:I

    iget v3, p0, Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;->strokeColor:I

    invoke-direct {p0, v1, v2, v3}, Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;->setDrawable(Landroid/graphics/drawable/GradientDrawable;II)V

    const v1, -0x10100a7

    .line 152
    filled-new-array {v1}, [I

    move-result-object v1

    iget-object v2, p0, Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;->gd_background:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 155
    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public setCornerRadius(I)V
    .locals 0

    int-to-float p1, p1

    .line 102
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;->dp2px(F)I

    move-result p1

    iput p1, p0, Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;->cornerRadius:I

    .line 103
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;->setBgSelector()V

    return-void
.end method

.method public setIsRadiusHalfHeight(Z)V
    .locals 0

    .line 79
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;->isRadiusHalfHeight:Z

    .line 80
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;->setBgSelector()V

    return-void
.end method

.method public setIsWidthHeightEqual(Z)V
    .locals 0

    .line 84
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;->isWidthHeightEqual:Z

    .line 85
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;->setBgSelector()V

    return-void
.end method

.method public setStrokeColor(I)V
    .locals 0

    .line 120
    iput p1, p0, Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;->strokeColor:I

    .line 121
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;->setBgSelector()V

    return-void
.end method

.method public setStrokeWidth(I)V
    .locals 0

    int-to-float p1, p1

    .line 111
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;->dp2px(F)I

    move-result p1

    iput p1, p0, Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;->strokeWidth:I

    .line 112
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;->setBgSelector()V

    return-void
.end method

.method protected sp2px(F)I
    .locals 1

    .line 138
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;->context:Landroid/content/Context;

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
