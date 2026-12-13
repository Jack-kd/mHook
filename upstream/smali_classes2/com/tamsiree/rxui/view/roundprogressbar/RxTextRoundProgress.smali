.class public Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress;
.super Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;
.source "RxTextRoundProgress.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress$SavedState;
    }
.end annotation


# static fields
.field protected static final DEFAULT_TEXT_MARGIN:I = 0xa

.field protected static final DEFAULT_TEXT_SIZE:I = 0x10


# instance fields
.field private colorTextProgress:I

.field private textProgress:Ljava/lang/String;

.field private textProgressMargin:I

.field private textProgressSize:I

.field private tvProgress:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 37
    invoke-direct {p0, p1, p2}, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 41
    invoke-direct {p0, p1, p2, p3}, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method private alignTextProgressInsideProgress()V
    .locals 3

    .line 172
    iget-object v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress;->tvProgress:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    .line 173
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress;->isReverse()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x5

    .line 174
    sget v2, Lcom/tamsiree/rxui/R$id;->layout_progress:I

    invoke-virtual {v0, v1, v2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    const/16 v1, 0x12

    .line 175
    sget v2, Lcom/tamsiree/rxui/R$id;->layout_progress:I

    invoke-virtual {v0, v1, v2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    goto :goto_0

    :cond_0
    const/4 v1, 0x7

    .line 177
    sget v2, Lcom/tamsiree/rxui/R$id;->layout_progress:I

    invoke-virtual {v0, v1, v2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    const/16 v1, 0x13

    .line 178
    sget v2, Lcom/tamsiree/rxui/R$id;->layout_progress:I

    invoke-virtual {v0, v1, v2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    .line 180
    :goto_0
    iget-object v1, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress;->tvProgress:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private alignTextProgressOutsideProgress()V
    .locals 3

    .line 184
    iget-object v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress;->tvProgress:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    .line 185
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress;->isReverse()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    .line 186
    sget v2, Lcom/tamsiree/rxui/R$id;->layout_progress:I

    invoke-virtual {v0, v1, v2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    const/16 v1, 0x10

    .line 187
    sget v2, Lcom/tamsiree/rxui/R$id;->layout_progress:I

    invoke-virtual {v0, v1, v2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    goto :goto_0

    :cond_0
    const/4 v1, 0x1

    .line 189
    sget v2, Lcom/tamsiree/rxui/R$id;->layout_progress:I

    invoke-virtual {v0, v1, v2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    const/16 v1, 0x11

    .line 190
    sget v2, Lcom/tamsiree/rxui/R$id;->layout_progress:I

    invoke-virtual {v0, v1, v2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    .line 192
    :goto_0
    iget-object v1, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress;->tvProgress:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private clearTextProgressAlign()V
    .locals 3

    .line 159
    iget-object v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress;->tvProgress:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v1, 0x5

    const/4 v2, 0x0

    .line 160
    invoke-virtual {v0, v1, v2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    const/4 v1, 0x7

    .line 161
    invoke-virtual {v0, v1, v2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    .line 162
    invoke-virtual {v0, v2, v2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    const/4 v1, 0x1

    .line 163
    invoke-virtual {v0, v1, v2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    const/16 v1, 0x10

    .line 164
    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout$LayoutParams;->removeRule(I)V

    const/16 v1, 0x11

    .line 165
    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout$LayoutParams;->removeRule(I)V

    const/16 v1, 0x12

    .line 166
    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout$LayoutParams;->removeRule(I)V

    const/16 v1, 0x13

    .line 167
    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout$LayoutParams;->removeRule(I)V

    .line 168
    iget-object v1, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress;->tvProgress:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private drawTextProgress()V
    .locals 2

    .line 94
    iget-object v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress;->tvProgress:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress;->textProgress:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private drawTextProgressColor()V
    .locals 2

    .line 98
    iget-object v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress;->tvProgress:Landroid/widget/TextView;

    iget v1, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress;->colorTextProgress:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method

.method private drawTextProgressMargin()V
    .locals 3

    .line 106
    iget-object v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress;->tvProgress:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 107
    iget v1, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress;->textProgressMargin:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, v1, v2}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 108
    iget-object v1, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress;->tvProgress:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private drawTextProgressPosition()V
    .locals 4

    .line 124
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress;->clearTextProgressAlign()V

    .line 126
    iget-object v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress;->tvProgress:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getMeasuredWidth()I

    move-result v0

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress;->getTextProgressMargin()I

    move-result v1

    mul-int/lit8 v1, v1, 0x2

    add-int/2addr v0, v1

    .line 127
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress;->getMax()F

    move-result v1

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress;->getProgress()F

    move-result v2

    div-float/2addr v1, v2

    .line 128
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress;->getLayoutWidth()F

    move-result v2

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress;->getPadding()I

    move-result v3

    mul-int/lit8 v3, v3, 0x2

    int-to-float v3, v3

    sub-float/2addr v2, v3

    div-float/2addr v2, v1

    float-to-int v1, v2

    .line 129
    iget v2, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress;->textProgressMargin:I

    add-int/2addr v0, v2

    if-ge v0, v1, :cond_0

    .line 130
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress;->alignTextProgressInsideProgress()V

    return-void

    .line 132
    :cond_0
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress;->alignTextProgressOutsideProgress()V

    return-void
.end method

.method private drawTextProgressSize()V
    .locals 3

    .line 102
    iget-object v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress;->tvProgress:Landroid/widget/TextView;

    iget v1, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress;->textProgressSize:I

    int-to-float v1, v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    return-void
.end method


# virtual methods
.method protected drawProgress(Landroid/widget/LinearLayout;FFFIIIZ)V
    .locals 2

    .line 72
    invoke-virtual {p0, p7}, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress;->createGradientDrawable(I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p7

    .line 73
    div-int/lit8 p8, p6, 0x2

    sub-int/2addr p5, p8

    int-to-float p5, p5

    const/16 p8, 0x8

    .line 74
    new-array p8, p8, [F

    const/4 v0, 0x0

    aput p5, p8, v0

    const/4 v0, 0x1

    aput p5, p8, v0

    const/4 v0, 0x2

    aput p5, p8, v0

    const/4 v1, 0x3

    aput p5, p8, v1

    const/4 v1, 0x4

    aput p5, p8, v1

    const/4 v1, 0x5

    aput p5, p8, v1

    const/4 v1, 0x6

    aput p5, p8, v1

    const/4 v1, 0x7

    aput p5, p8, v1

    invoke-virtual {p7, p8}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    .line 75
    invoke-virtual {p1, p7}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    div-float/2addr p2, p3

    mul-int/2addr p6, v0

    int-to-float p3, p6

    sub-float/2addr p4, p3

    div-float/2addr p4, p2

    float-to-int p2, p4

    .line 79
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p3

    .line 80
    iput p2, p3, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 81
    invoke-virtual {p1, p3}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public getProgressText()Ljava/lang/String;
    .locals 1

    .line 196
    iget-object v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress;->textProgress:Ljava/lang/String;

    return-object v0
.end method

.method public getTextProgressColor()I
    .locals 1

    .line 212
    iget v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress;->colorTextProgress:I

    return v0
.end method

.method public getTextProgressMargin()I
    .locals 1

    .line 231
    iget v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress;->textProgressMargin:I

    return v0
.end method

.method public getTextProgressSize()I
    .locals 1

    .line 221
    iget v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress;->textProgressSize:I

    return v0
.end method

.method protected initLayout()I
    .locals 1

    .line 46
    sget v0, Lcom/tamsiree/rxui/R$layout;->layout_text_round_corner_progress_bar:I

    return v0
.end method

.method protected initStyleable(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2

    .line 51
    sget-object v0, Lcom/tamsiree/rxui/R$styleable;->RxTextRoundProgress:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p2

    .line 53
    sget v0, Lcom/tamsiree/rxui/R$styleable;->RxTextRoundProgress_rcTextProgressColor:I

    const/4 v1, -0x1

    invoke-virtual {p2, v0, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress;->colorTextProgress:I

    .line 55
    sget v0, Lcom/tamsiree/rxui/R$styleable;->RxTextRoundProgress_rcTextProgressSize:I

    const/high16 v1, 0x41800000    # 16.0f

    invoke-static {p1, v1}, Lcom/tamsiree/rxkit/RxImageTool;->dp2px(Landroid/content/Context;F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p2, v0, v1}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress;->textProgressSize:I

    .line 56
    sget v0, Lcom/tamsiree/rxui/R$styleable;->RxTextRoundProgress_rcTextProgressMargin:I

    const/high16 v1, 0x41200000    # 10.0f

    invoke-static {p1, v1}, Lcom/tamsiree/rxkit/RxImageTool;->dp2px(Landroid/content/Context;F)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {p2, v0, p1}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p1

    float-to-int p1, p1

    iput p1, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress;->textProgressMargin:I

    .line 58
    sget p1, Lcom/tamsiree/rxui/R$styleable;->RxTextRoundProgress_rcTextProgress:I

    invoke-virtual {p2, p1}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress;->textProgress:Ljava/lang/String;

    .line 60
    invoke-virtual {p2}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method

.method protected initView()V
    .locals 1

    .line 65
    sget v0, Lcom/tamsiree/rxui/R$id;->tv_progress:I

    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress;->tvProgress:Landroid/widget/TextView;

    .line 66
    invoke-virtual {v0}, Landroid/widget/TextView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    return-void
.end method

.method public onGlobalLayout()V
    .locals 1

    .line 242
    iget-object v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress;->tvProgress:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    .line 243
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress;->drawTextProgressPosition()V

    return-void
.end method

.method protected onRestoreInstanceState(Landroid/os/Parcelable;)V
    .locals 1

    .line 261
    instance-of v0, p1, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress$SavedState;

    if-nez v0, :cond_0

    .line 262
    invoke-super {p0, p1}, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    return-void

    .line 266
    :cond_0
    check-cast p1, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress$SavedState;

    .line 267
    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress$SavedState;->getSuperState()Landroid/os/Parcelable;

    move-result-object v0

    invoke-super {p0, v0}, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    .line 269
    iget v0, p1, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress$SavedState;->colorTextProgress:I

    iput v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress;->colorTextProgress:I

    .line 270
    iget v0, p1, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress$SavedState;->textProgressSize:I

    iput v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress;->textProgressSize:I

    .line 271
    iget v0, p1, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress$SavedState;->textProgressMargin:I

    iput v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress;->textProgressMargin:I

    .line 273
    iget-object p1, p1, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress$SavedState;->textProgress:Ljava/lang/String;

    iput-object p1, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress;->textProgress:Ljava/lang/String;

    return-void
.end method

.method protected onSaveInstanceState()Landroid/os/Parcelable;
    .locals 2

    .line 248
    invoke-super {p0}, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->onSaveInstanceState()Landroid/os/Parcelable;

    move-result-object v0

    .line 249
    new-instance v1, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress$SavedState;

    invoke-direct {v1, v0}, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress$SavedState;-><init>(Landroid/os/Parcelable;)V

    .line 251
    iget v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress;->colorTextProgress:I

    iput v0, v1, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress$SavedState;->colorTextProgress:I

    .line 252
    iget v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress;->textProgressSize:I

    iput v0, v1, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress$SavedState;->textProgressSize:I

    .line 253
    iget v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress;->textProgressMargin:I

    iput v0, v1, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress$SavedState;->textProgressMargin:I

    .line 255
    iget-object v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress;->textProgress:Ljava/lang/String;

    iput-object v0, v1, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress$SavedState;->textProgress:Ljava/lang/String;

    return-object v1
.end method

.method protected onViewDraw()V
    .locals 0

    .line 86
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress;->drawTextProgress()V

    .line 87
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress;->drawTextProgressSize()V

    .line 88
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress;->drawTextProgressMargin()V

    .line 89
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress;->drawTextProgressPosition()V

    .line 90
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress;->drawTextProgressColor()V

    return-void
.end method

.method public setProgress(F)V
    .locals 0

    .line 207
    invoke-super {p0, p1}, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->setProgress(F)V

    .line 208
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress;->drawTextProgressPosition()V

    return-void
.end method

.method public setProgressText(Ljava/lang/String;)V
    .locals 0

    .line 200
    iput-object p1, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress;->textProgress:Ljava/lang/String;

    .line 201
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress;->drawTextProgress()V

    .line 202
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress;->drawTextProgressPosition()V

    return-void
.end method

.method public setTextProgressColor(I)V
    .locals 0

    .line 216
    iput p1, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress;->colorTextProgress:I

    .line 217
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress;->drawTextProgressColor()V

    return-void
.end method

.method public setTextProgressMargin(I)V
    .locals 0

    .line 235
    iput p1, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress;->textProgressMargin:I

    .line 236
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress;->drawTextProgressMargin()V

    .line 237
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress;->drawTextProgressPosition()V

    return-void
.end method

.method public setTextProgressSize(I)V
    .locals 0

    .line 225
    iput p1, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress;->textProgressSize:I

    .line 226
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress;->drawTextProgressSize()V

    .line 227
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress;->drawTextProgressPosition()V

    return-void
.end method
