.class public abstract Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;
.super Landroid/widget/LinearLayout;
.source "RxBaseRoundProgress.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress$OnProgressChangedListener;,
        Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress$SavedState;
    }
.end annotation


# static fields
.field protected static final DEFAULT_BACKGROUND_PADDING:I = 0x0

.field protected static final DEFAULT_MAX_PROGRESS:I = 0x64

.field protected static final DEFAULT_PROGRESS:I = 0x0

.field protected static final DEFAULT_PROGRESS_RADIUS:I = 0x1e

.field protected static final DEFAULT_SECONDARY_PROGRESS:I


# instance fields
.field private colorBackground:I

.field private colorProgress:I

.field private colorSecondaryProgress:I

.field private isReverse:Z

.field private layoutBackground:Landroid/widget/LinearLayout;

.field private layoutProgress:Landroid/widget/LinearLayout;

.field private layoutSecondaryProgress:Landroid/widget/LinearLayout;

.field private max:F

.field private padding:I

.field private progress:F

.field private progressChangedListener:Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress$OnProgressChangedListener;

.field private radius:I

.field private secondaryProgress:F

.field private totalWidth:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 54
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 55
    invoke-virtual {p0, p1, v0}, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->setup(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 59
    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 60
    invoke-virtual {p0, p1, p2}, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->setup(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 65
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 66
    invoke-virtual {p0, p1, p2}, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->setup(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 0

    .line 71
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    .line 72
    invoke-virtual {p0, p1, p2}, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->setup(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method private drawBackgroundProgress()V
    .locals 5

    .line 156
    iget v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->colorBackground:I

    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->createGradientDrawable(I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    .line 157
    iget v1, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->radius:I

    iget v2, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->padding:I

    const/4 v3, 0x2

    div-int/2addr v2, v3

    sub-int/2addr v1, v2

    int-to-float v1, v1

    const/16 v2, 0x8

    .line 158
    new-array v2, v2, [F

    const/4 v4, 0x0

    aput v1, v2, v4

    const/4 v4, 0x1

    aput v1, v2, v4

    aput v1, v2, v3

    const/4 v3, 0x3

    aput v1, v2, v3

    const/4 v3, 0x4

    aput v1, v2, v3

    const/4 v3, 0x5

    aput v1, v2, v3

    const/4 v3, 0x6

    aput v1, v2, v3

    const/4 v3, 0x7

    aput v1, v2, v3

    invoke-virtual {v0, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    .line 159
    iget-object v1, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->layoutBackground:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method private drawPadding()V
    .locals 2

    .line 200
    iget-object v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->layoutBackground:Landroid/widget/LinearLayout;

    iget v1, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->padding:I

    invoke-virtual {v0, v1, v1, v1, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    return-void
.end method

.method private drawPrimaryProgress()V
    .locals 9

    .line 171
    iget-object v1, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->layoutProgress:Landroid/widget/LinearLayout;

    iget v2, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->max:F

    iget v3, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->progress:F

    iget v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->totalWidth:I

    int-to-float v4, v0

    iget v5, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->radius:I

    iget v6, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->padding:I

    iget v7, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->colorProgress:I

    iget-boolean v8, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->isReverse:Z

    move-object v0, p0

    invoke-virtual/range {v0 .. v8}, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->drawProgress(Landroid/widget/LinearLayout;FFFIIIZ)V

    return-void
.end method

.method private drawProgressReverse()V
    .locals 1

    .line 179
    iget-object v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->layoutProgress:Landroid/widget/LinearLayout;

    invoke-direct {p0, v0}, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->setupReverse(Landroid/widget/LinearLayout;)V

    .line 180
    iget-object v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->layoutSecondaryProgress:Landroid/widget/LinearLayout;

    invoke-direct {p0, v0}, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->setupReverse(Landroid/widget/LinearLayout;)V

    return-void
.end method

.method private drawSecondaryProgress()V
    .locals 9

    .line 175
    iget-object v1, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->layoutSecondaryProgress:Landroid/widget/LinearLayout;

    iget v2, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->max:F

    iget v3, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->secondaryProgress:F

    iget v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->totalWidth:I

    int-to-float v4, v0

    iget v5, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->radius:I

    iget v6, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->padding:I

    iget v7, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->colorSecondaryProgress:I

    iget-boolean v8, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->isReverse:Z

    move-object v0, p0

    invoke-virtual/range {v0 .. v8}, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->drawProgress(Landroid/widget/LinearLayout;FFFIIIZ)V

    return-void
.end method

.method private removeLayoutParamsRule(Landroid/widget/RelativeLayout$LayoutParams;)V
    .locals 1

    const/16 v0, 0xb

    .line 205
    invoke-virtual {p1, v0}, Landroid/widget/RelativeLayout$LayoutParams;->removeRule(I)V

    const/16 v0, 0x15

    .line 206
    invoke-virtual {p1, v0}, Landroid/widget/RelativeLayout$LayoutParams;->removeRule(I)V

    const/16 v0, 0x9

    .line 207
    invoke-virtual {p1, v0}, Landroid/widget/RelativeLayout$LayoutParams;->removeRule(I)V

    const/16 v0, 0x14

    .line 208
    invoke-virtual {p1, v0}, Landroid/widget/RelativeLayout$LayoutParams;->removeRule(I)V

    return-void
.end method

.method private setupReverse(Landroid/widget/LinearLayout;)V
    .locals 2

    .line 185
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    .line 186
    invoke-direct {p0, v0}, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->removeLayoutParamsRule(Landroid/widget/RelativeLayout$LayoutParams;)V

    .line 187
    iget-boolean v1, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->isReverse:Z

    if-eqz v1, :cond_0

    const/16 v1, 0xb

    .line 188
    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    const/16 v1, 0x15

    .line 190
    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    goto :goto_0

    :cond_0
    const/16 v1, 0x9

    .line 192
    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    const/16 v1, 0x14

    .line 194
    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 196
    :goto_0
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method


# virtual methods
.method protected createGradientDrawable(I)Landroid/graphics/drawable/GradientDrawable;
    .locals 2

    .line 164
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v1, 0x0

    .line 165
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 166
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    return-object v0
.end method

.method protected drawAll()V
    .locals 0

    .line 146
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->drawBackgroundProgress()V

    .line 147
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->drawPadding()V

    .line 148
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->drawProgressReverse()V

    .line 149
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->drawPrimaryProgress()V

    .line 150
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->drawSecondaryProgress()V

    .line 151
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->onViewDraw()V

    return-void
.end method

.method protected abstract drawProgress(Landroid/widget/LinearLayout;FFFIIIZ)V
.end method

.method public getLayoutWidth()F
    .locals 1

    .line 270
    iget v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->totalWidth:I

    int-to-float v0, v0

    return v0
.end method

.method public getMax()F
    .locals 1

    .line 255
    iget v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->max:F

    return v0
.end method

.method public getPadding()I
    .locals 1

    .line 242
    iget v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->padding:I

    return v0
.end method

.method public getProgress()F
    .locals 1

    .line 274
    iget v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->progress:F

    return v0
.end method

.method public getProgressBackgroundColor()I
    .locals 1

    .line 313
    iget v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->colorBackground:I

    return v0
.end method

.method public getProgressColor()I
    .locals 1

    .line 322
    iget v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->colorProgress:I

    return v0
.end method

.method public getRadius()I
    .locals 1

    .line 229
    iget v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->radius:I

    return v0
.end method

.method public getSecondaryProgress()F
    .locals 1

    .line 295
    iget v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->secondaryProgress:F

    return v0
.end method

.method public getSecondaryProgressColor()I
    .locals 1

    .line 331
    iget v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->colorSecondaryProgress:I

    return v0
.end method

.method public getSecondaryProgressWidth()F
    .locals 1

    .line 288
    iget-object v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->layoutSecondaryProgress:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_0

    .line 289
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getWidth()I

    move-result v0

    int-to-float v0, v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method protected abstract initLayout()I
.end method

.method protected abstract initStyleable(Landroid/content/Context;Landroid/util/AttributeSet;)V
.end method

.method protected abstract initView()V
.end method

.method public invalidate()V
    .locals 0

    .line 345
    invoke-super {p0}, Landroid/widget/LinearLayout;->invalidate()V

    .line 346
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->drawAll()V

    return-void
.end method

.method public isReverse()Z
    .locals 1

    .line 218
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->isReverse:Z

    return v0
.end method

.method synthetic lambda$onSizeChanged$0$com-tamsiree-rxui-view-roundprogressbar-common-RxBaseRoundProgress()V
    .locals 0

    .line 139
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->drawPrimaryProgress()V

    .line 140
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->drawSecondaryProgress()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 0

    .line 464
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->onDraw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method protected onLayout(ZIIII)V
    .locals 0

    .line 459
    invoke-super/range {p0 .. p5}, Landroid/widget/LinearLayout;->onLayout(ZIIII)V

    return-void
.end method

.method protected onMeasure(II)V
    .locals 0

    .line 469
    invoke-super {p0, p1, p2}, Landroid/widget/LinearLayout;->onMeasure(II)V

    return-void
.end method

.method protected onRestoreInstanceState(Landroid/os/Parcelable;)V
    .locals 1

    .line 371
    instance-of v0, p1, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress$SavedState;

    if-nez v0, :cond_0

    .line 372
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    return-void

    .line 376
    :cond_0
    check-cast p1, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress$SavedState;

    .line 377
    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress$SavedState;->getSuperState()Landroid/os/Parcelable;

    move-result-object v0

    invoke-super {p0, v0}, Landroid/widget/LinearLayout;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    .line 379
    iget v0, p1, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress$SavedState;->radius:I

    iput v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->radius:I

    .line 380
    iget v0, p1, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress$SavedState;->padding:I

    iput v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->padding:I

    .line 382
    iget v0, p1, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress$SavedState;->colorBackground:I

    iput v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->colorBackground:I

    .line 383
    iget v0, p1, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress$SavedState;->colorProgress:I

    iput v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->colorProgress:I

    .line 384
    iget v0, p1, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress$SavedState;->colorSecondaryProgress:I

    iput v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->colorSecondaryProgress:I

    .line 386
    iget v0, p1, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress$SavedState;->max:F

    iput v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->max:F

    .line 387
    iget v0, p1, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress$SavedState;->progress:F

    iput v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->progress:F

    .line 388
    iget v0, p1, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress$SavedState;->secondaryProgress:F

    iput v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->secondaryProgress:F

    .line 390
    iget-boolean p1, p1, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress$SavedState;->isReverse:Z

    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->isReverse:Z

    return-void
.end method

.method protected onSaveInstanceState()Landroid/os/Parcelable;
    .locals 2

    .line 351
    invoke-super {p0}, Landroid/widget/LinearLayout;->onSaveInstanceState()Landroid/os/Parcelable;

    move-result-object v0

    .line 352
    new-instance v1, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress$SavedState;

    invoke-direct {v1, v0}, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress$SavedState;-><init>(Landroid/os/Parcelable;)V

    .line 354
    iget v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->radius:I

    iput v0, v1, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress$SavedState;->radius:I

    .line 355
    iget v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->padding:I

    iput v0, v1, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress$SavedState;->padding:I

    .line 357
    iget v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->colorBackground:I

    iput v0, v1, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress$SavedState;->colorBackground:I

    .line 358
    iget v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->colorProgress:I

    iput v0, v1, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress$SavedState;->colorProgress:I

    .line 359
    iget v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->colorSecondaryProgress:I

    iput v0, v1, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress$SavedState;->colorSecondaryProgress:I

    .line 361
    iget v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->max:F

    iput v0, v1, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress$SavedState;->max:F

    .line 362
    iget v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->progress:F

    iput v0, v1, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress$SavedState;->progress:F

    .line 363
    iget v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->secondaryProgress:F

    iput v0, v1, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress$SavedState;->secondaryProgress:F

    .line 365
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->isReverse:Z

    iput-boolean v0, v1, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress$SavedState;->isReverse:Z

    return-object v1
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 135
    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/LinearLayout;->onSizeChanged(IIII)V

    .line 136
    iput p1, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->totalWidth:I

    .line 137
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->drawAll()V

    .line 138
    new-instance p1, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress$$ExternalSyntheticLambda0;-><init>(Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;)V

    const-wide/16 p2, 0x5

    invoke-virtual {p0, p1, p2, p3}, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method protected abstract onViewDraw()V
.end method

.method public setMax(F)V
    .locals 1

    const/4 v0, 0x0

    cmpl-float v0, p1, v0

    if-ltz v0, :cond_0

    .line 260
    iput p1, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->max:F

    .line 262
    :cond_0
    iget v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->progress:F

    cmpl-float v0, v0, p1

    if-lez v0, :cond_1

    .line 263
    iput p1, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->progress:F

    .line 265
    :cond_1
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->drawPrimaryProgress()V

    .line 266
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->drawSecondaryProgress()V

    return-void
.end method

.method public setOnProgressChangedListener(Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress$OnProgressChangedListener;)V
    .locals 0

    .line 340
    iput-object p1, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->progressChangedListener:Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress$OnProgressChangedListener;

    return-void
.end method

.method public setPadding(I)V
    .locals 0

    if-ltz p1, :cond_0

    .line 247
    iput p1, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->padding:I

    .line 249
    :cond_0
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->drawPadding()V

    .line 250
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->drawPrimaryProgress()V

    .line 251
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->drawSecondaryProgress()V

    return-void
.end method

.method public setProgress(F)V
    .locals 4

    const/4 v0, 0x0

    cmpg-float v1, p1, v0

    if-gez v1, :cond_0

    .line 279
    iput v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->progress:F

    goto :goto_0

    .line 280
    :cond_0
    iget v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->max:F

    invoke-static {p1, v0}, Ljava/lang/Math;->min(FF)F

    move-result p1

    iput p1, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->progress:F

    .line 281
    :goto_0
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->drawPrimaryProgress()V

    .line 282
    iget-object p1, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->progressChangedListener:Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress$OnProgressChangedListener;

    if-eqz p1, :cond_1

    .line 283
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->getId()I

    move-result v0

    iget v1, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->progress:F

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-interface {p1, v0, v1, v2, v3}, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress$OnProgressChangedListener;->onProgressChanged(IFZZ)V

    :cond_1
    return-void
.end method

.method public setProgressBackgroundColor(I)V
    .locals 0

    .line 317
    iput p1, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->colorBackground:I

    .line 318
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->drawBackgroundProgress()V

    return-void
.end method

.method public setProgressColor(I)V
    .locals 0

    .line 326
    iput p1, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->colorProgress:I

    .line 327
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->drawPrimaryProgress()V

    return-void
.end method

.method public setRadius(I)V
    .locals 0

    if-ltz p1, :cond_0

    .line 234
    iput p1, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->radius:I

    .line 236
    :cond_0
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->drawBackgroundProgress()V

    .line 237
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->drawPrimaryProgress()V

    .line 238
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->drawSecondaryProgress()V

    return-void
.end method

.method public setReverse(Z)V
    .locals 0

    .line 222
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->isReverse:Z

    .line 223
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->drawProgressReverse()V

    .line 224
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->drawPrimaryProgress()V

    .line 225
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->drawSecondaryProgress()V

    return-void
.end method

.method public setSecondaryProgress(F)V
    .locals 4

    const/4 v0, 0x0

    cmpg-float v1, p1, v0

    if-gez v1, :cond_0

    .line 300
    iput v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->secondaryProgress:F

    goto :goto_0

    .line 301
    :cond_0
    iget v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->max:F

    cmpl-float v1, p1, v0

    if-lez v1, :cond_1

    .line 302
    iput v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->secondaryProgress:F

    goto :goto_0

    .line 304
    :cond_1
    iput p1, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->secondaryProgress:F

    .line 306
    :goto_0
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->drawSecondaryProgress()V

    .line 307
    iget-object p1, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->progressChangedListener:Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress$OnProgressChangedListener;

    if-eqz p1, :cond_2

    .line 308
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->getId()I

    move-result v0

    iget v1, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->secondaryProgress:F

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-interface {p1, v0, v1, v2, v3}, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress$OnProgressChangedListener;->onProgressChanged(IFZZ)V

    :cond_2
    return-void
.end method

.method public setSecondaryProgressColor(I)V
    .locals 0

    .line 335
    iput p1, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->colorSecondaryProgress:I

    .line 336
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->drawSecondaryProgress()V

    return-void
.end method

.method public setup(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 92
    invoke-virtual {p0, p1, p2}, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->setupStyleable(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 94
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->removeAllViews()V

    .line 96
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->initLayout()I

    move-result p2

    invoke-virtual {p1, p2, p0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    .line 98
    sget p1, Lcom/tamsiree/rxui/R$id;->layout_background:I

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->layoutBackground:Landroid/widget/LinearLayout;

    .line 99
    sget p1, Lcom/tamsiree/rxui/R$id;->layout_progress:I

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->layoutProgress:Landroid/widget/LinearLayout;

    .line 100
    sget p1, Lcom/tamsiree/rxui/R$id;->layout_secondary_progress:I

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->layoutSecondaryProgress:Landroid/widget/LinearLayout;

    .line 102
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->initView()V

    return-void
.end method

.method public setupStyleable(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 4

    .line 109
    sget-object v0, Lcom/tamsiree/rxui/R$styleable;->RxBaseRoundProgress:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v0

    .line 111
    sget v1, Lcom/tamsiree/rxui/R$styleable;->RxBaseRoundProgress_rcRadius:I

    const/high16 v2, 0x41f00000    # 30.0f

    invoke-static {p1, v2}, Lcom/tamsiree/rxkit/RxImageTool;->dp2px(Landroid/content/Context;F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0, v1, v2}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v1

    float-to-int v1, v1

    iput v1, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->radius:I

    .line 112
    sget v1, Lcom/tamsiree/rxui/R$styleable;->RxBaseRoundProgress_rcBackgroundPadding:I

    const/4 v2, 0x0

    invoke-static {p1, v2}, Lcom/tamsiree/rxkit/RxImageTool;->dp2px(Landroid/content/Context;F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v0, v1, v3}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v1

    float-to-int v1, v1

    iput v1, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->padding:I

    .line 114
    sget v1, Lcom/tamsiree/rxui/R$styleable;->RxBaseRoundProgress_rcReverse:I

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v1

    iput-boolean v1, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->isReverse:Z

    .line 116
    sget v1, Lcom/tamsiree/rxui/R$styleable;->RxBaseRoundProgress_rcMax:I

    const/high16 v3, 0x42c80000    # 100.0f

    invoke-virtual {v0, v1, v3}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v1

    iput v1, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->max:F

    .line 117
    sget v1, Lcom/tamsiree/rxui/R$styleable;->RxBaseRoundProgress_rcProgress:I

    invoke-virtual {v0, v1, v2}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v1

    iput v1, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->progress:F

    .line 118
    sget v1, Lcom/tamsiree/rxui/R$styleable;->RxBaseRoundProgress_rcSecondaryProgress:I

    invoke-virtual {v0, v1, v2}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v1

    iput v1, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->secondaryProgress:F

    .line 120
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/tamsiree/rxui/R$color;->round_corner_progress_bar_background_default:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    .line 121
    sget v2, Lcom/tamsiree/rxui/R$styleable;->RxBaseRoundProgress_rcBackgroundColor:I

    invoke-virtual {v0, v2, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v1

    iput v1, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->colorBackground:I

    .line 122
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/tamsiree/rxui/R$color;->round_corner_progress_bar_progress_default:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    .line 123
    sget v2, Lcom/tamsiree/rxui/R$styleable;->RxBaseRoundProgress_rcProgressColor:I

    invoke-virtual {v0, v2, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v1

    iput v1, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->colorProgress:I

    .line 124
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/tamsiree/rxui/R$color;->round_corner_progress_bar_secondary_progress_default:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    .line 125
    sget v2, Lcom/tamsiree/rxui/R$styleable;->RxBaseRoundProgress_rcSecondaryProgressColor:I

    invoke-virtual {v0, v2, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v1

    iput v1, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->colorSecondaryProgress:I

    .line 127
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    .line 129
    invoke-virtual {p0, p1, p2}, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->initStyleable(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method
