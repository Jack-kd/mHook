.class public Lcom/tamsiree/rxui/view/roundprogressbar/RxRoundProgress;
.super Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;
.source "RxRoundProgress.java"


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 42
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 46
    invoke-direct {p0, p1, p2}, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 50
    invoke-direct {p0, p1, p2, p3}, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 0

    .line 55
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    return-void
.end method


# virtual methods
.method protected drawProgress(Landroid/widget/LinearLayout;FFFIIIZ)V
    .locals 2

    .line 78
    invoke-virtual {p0, p7}, Lcom/tamsiree/rxui/view/roundprogressbar/RxRoundProgress;->createGradientDrawable(I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p7

    .line 79
    div-int/lit8 p8, p6, 0x2

    sub-int/2addr p5, p8

    int-to-float p5, p5

    const/16 p8, 0x8

    .line 80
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

    .line 81
    invoke-virtual {p1, p7}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    div-float/2addr p2, p3

    mul-int/2addr p6, v0

    int-to-float p3, p6

    sub-float/2addr p4, p3

    div-float/2addr p4, p2

    float-to-int p2, p4

    .line 85
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p3

    .line 86
    iput p2, p3, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 87
    invoke-virtual {p1, p3}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public initLayout()I
    .locals 1

    .line 60
    sget v0, Lcom/tamsiree/rxui/R$layout;->layout_round_corner_progress_bar:I

    return v0
.end method

.method protected initStyleable(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    return-void
.end method

.method protected initView()V
    .locals 0

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 0

    .line 107
    invoke-super {p0, p1}, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->onDraw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method protected onLayout(ZIIII)V
    .locals 0

    .line 97
    invoke-super/range {p0 .. p5}, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->onLayout(ZIIII)V

    return-void
.end method

.method protected onMeasure(II)V
    .locals 0

    .line 112
    invoke-super {p0, p1, p2}, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->onMeasure(II)V

    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 102
    invoke-super {p0, p1, p2, p3, p4}, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->onSizeChanged(IIII)V

    return-void
.end method

.method protected onViewDraw()V
    .locals 0

    return-void
.end method
