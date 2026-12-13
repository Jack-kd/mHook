.class public Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;
.super Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;
.source "RxIconRoundProgress.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress$OnIconClickListener;,
        Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress$SavedState;
    }
.end annotation


# static fields
.field protected static final DEFAULT_ICON_PADDING_BOTTOM:I = 0x0

.field protected static final DEFAULT_ICON_PADDING_LEFT:I = 0x0

.field protected static final DEFAULT_ICON_PADDING_RIGHT:I = 0x0

.field protected static final DEFAULT_ICON_PADDING_TOP:I = 0x0

.field protected static final DEFAULT_ICON_SIZE:I = 0x14


# instance fields
.field private colorIconBackground:I

.field private iconClickListener:Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress$OnIconClickListener;

.field private iconHeight:I

.field private iconPadding:I

.field private iconPaddingBottom:I

.field private iconPaddingLeft:I

.field private iconPaddingRight:I

.field private iconPaddingTop:I

.field private iconResource:I

.field private iconSize:I

.field private iconWidth:I

.field private ivProgressIcon:Landroid/widget/ImageView;

.field private llIcon:Landroid/widget/LinearLayout;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 51
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 55
    invoke-direct {p0, p1, p2}, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 59
    invoke-direct {p0, p1, p2, p3}, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 0

    .line 64
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    return-void
.end method

.method private drawIconBackgroundColor()V
    .locals 5

    .line 162
    iget v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->colorIconBackground:I

    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->createGradientDrawable(I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    .line 163
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->getRadius()I

    move-result v1

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->getPadding()I

    move-result v2

    const/4 v3, 0x2

    div-int/2addr v2, v3

    sub-int/2addr v1, v2

    int-to-float v1, v1

    const/16 v2, 0x8

    .line 164
    new-array v2, v2, [F

    const/4 v4, 0x0

    aput v1, v2, v4

    const/4 v4, 0x1

    aput v1, v2, v4

    const/4 v4, 0x0

    aput v4, v2, v3

    const/4 v3, 0x3

    aput v4, v2, v3

    const/4 v3, 0x4

    aput v4, v2, v3

    const/4 v3, 0x5

    aput v4, v2, v3

    const/4 v3, 0x6

    aput v1, v2, v3

    const/4 v3, 0x7

    aput v1, v2, v3

    invoke-virtual {v0, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    .line 165
    iget-object v1, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->llIcon:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method private drawImageIcon()V
    .locals 2

    .line 141
    iget-object v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->ivProgressIcon:Landroid/widget/ImageView;

    iget v1, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->iconResource:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    return-void
.end method

.method private drawImageIconPadding()V
    .locals 5

    .line 153
    iget v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->iconPadding:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_1

    if-nez v0, :cond_0

    goto :goto_0

    .line 156
    :cond_0
    iget-object v1, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->ivProgressIcon:Landroid/widget/ImageView;

    invoke-virtual {v1, v0, v0, v0, v0}, Landroid/widget/ImageView;->setPadding(IIII)V

    goto :goto_1

    .line 154
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->ivProgressIcon:Landroid/widget/ImageView;

    iget v1, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->iconPaddingLeft:I

    iget v2, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->iconPaddingTop:I

    iget v3, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->iconPaddingRight:I

    iget v4, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->iconPaddingBottom:I

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 158
    :goto_1
    iget-object v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->ivProgressIcon:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->invalidate()V

    return-void
.end method

.method private drawImageIconSize()V
    .locals 4

    .line 145
    iget v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->iconSize:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 146
    iget-object v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->ivProgressIcon:Landroid/widget/ImageView;

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    iget v2, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->iconWidth:I

    iget v3, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->iconHeight:I

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void

    .line 148
    :cond_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->ivProgressIcon:Landroid/widget/ImageView;

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    iget v2, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->iconSize:I

    invoke-direct {v1, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method


# virtual methods
.method protected drawProgress(Landroid/widget/LinearLayout;FFFIIIZ)V
    .locals 12

    move/from16 v0, p7

    .line 115
    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->createGradientDrawable(I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    .line 116
    div-int/lit8 v1, p6, 0x2

    sub-int v1, p5, v1

    const/4 v2, 0x7

    const/4 v3, 0x6

    const/4 v4, 0x5

    const/4 v5, 0x4

    const/4 v6, 0x3

    const/4 v7, 0x1

    const/4 v8, 0x0

    const/16 v9, 0x8

    const/4 v10, 0x2

    if-eqz p8, :cond_0

    cmpl-float v11, p3, p2

    if-eqz v11, :cond_0

    int-to-float v1, v1

    .line 118
    new-array v9, v9, [F

    aput v1, v9, v8

    aput v1, v9, v7

    aput v1, v9, v10

    aput v1, v9, v6

    aput v1, v9, v5

    aput v1, v9, v4

    aput v1, v9, v3

    aput v1, v9, v2

    invoke-virtual {v0, v9}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    goto :goto_0

    :cond_0
    int-to-float v1, v1

    .line 120
    new-array v9, v9, [F

    const/4 v11, 0x0

    aput v11, v9, v8

    aput v11, v9, v7

    aput v1, v9, v10

    aput v1, v9, v6

    aput v1, v9, v5

    aput v1, v9, v4

    aput v11, v9, v3

    aput v11, v9, v2

    invoke-virtual {v0, v9}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    .line 123
    :goto_0
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    div-float/2addr p2, p3

    mul-int/lit8 p3, p6, 0x2

    .line 126
    iget-object v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->ivProgressIcon:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getWidth()I

    move-result v0

    add-int/2addr p3, v0

    int-to-float p3, p3

    sub-float p3, p4, p3

    div-float/2addr p3, p2

    float-to-int p2, p3

    .line 127
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p3

    .line 128
    iput p2, p3, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 129
    invoke-virtual {p1, p3}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public getColorIconBackground()I
    .locals 1

    .line 244
    iget v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->colorIconBackground:I

    return v0
.end method

.method public getIconImageResource()I
    .locals 1

    .line 169
    iget v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->iconResource:I

    return v0
.end method

.method public getIconPadding()I
    .locals 1

    .line 189
    iget v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->iconPadding:I

    return v0
.end method

.method public getIconPaddingBottom()I
    .locals 1

    .line 233
    iget v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->iconPaddingBottom:I

    return v0
.end method

.method public getIconPaddingLeft()I
    .locals 1

    .line 200
    iget v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->iconPaddingLeft:I

    return v0
.end method

.method public getIconPaddingRight()I
    .locals 1

    .line 211
    iget v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->iconPaddingRight:I

    return v0
.end method

.method public getIconPaddingTop()I
    .locals 1

    .line 222
    iget v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->iconPaddingTop:I

    return v0
.end method

.method public getIconSize()I
    .locals 1

    .line 178
    iget v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->iconSize:I

    return v0
.end method

.method public initLayout()I
    .locals 1

    .line 69
    sget v0, Lcom/tamsiree/rxui/R$layout;->layout_icon_round_corner_progress_bar:I

    return v0
.end method

.method protected initStyleable(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 4

    .line 74
    sget-object v0, Lcom/tamsiree/rxui/R$styleable;->RxIconRoundProgress:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p2

    .line 76
    sget v0, Lcom/tamsiree/rxui/R$styleable;->RxIconRoundProgress_rcIconSrc:I

    sget v1, Lcom/tamsiree/rxui/R$drawable;->clover:I

    invoke-virtual {p2, v0, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->iconResource:I

    .line 78
    sget v0, Lcom/tamsiree/rxui/R$styleable;->RxIconRoundProgress_rcIconSize:I

    const/high16 v1, -0x40800000    # -1.0f

    invoke-virtual {p2, v0, v1}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->iconSize:I

    .line 79
    sget v0, Lcom/tamsiree/rxui/R$styleable;->RxIconRoundProgress_rcIconWidth:I

    const/high16 v2, 0x41a00000    # 20.0f

    invoke-static {p1, v2}, Lcom/tamsiree/rxkit/RxImageTool;->dp2px(Landroid/content/Context;F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {p2, v0, v3}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->iconWidth:I

    .line 80
    sget v0, Lcom/tamsiree/rxui/R$styleable;->RxIconRoundProgress_rcIconHeight:I

    invoke-static {p1, v2}, Lcom/tamsiree/rxkit/RxImageTool;->dp2px(Landroid/content/Context;F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {p2, v0, v2}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->iconHeight:I

    .line 81
    sget v0, Lcom/tamsiree/rxui/R$styleable;->RxIconRoundProgress_rcIconPadding:I

    invoke-virtual {p2, v0, v1}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->iconPadding:I

    .line 82
    sget v0, Lcom/tamsiree/rxui/R$styleable;->RxIconRoundProgress_rcIconPaddingLeft:I

    const/4 v1, 0x0

    invoke-static {p1, v1}, Lcom/tamsiree/rxkit/RxImageTool;->dp2px(Landroid/content/Context;F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {p2, v0, v2}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->iconPaddingLeft:I

    .line 83
    sget v0, Lcom/tamsiree/rxui/R$styleable;->RxIconRoundProgress_rcIconPaddingRight:I

    invoke-static {p1, v1}, Lcom/tamsiree/rxkit/RxImageTool;->dp2px(Landroid/content/Context;F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {p2, v0, v2}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->iconPaddingRight:I

    .line 84
    sget v0, Lcom/tamsiree/rxui/R$styleable;->RxIconRoundProgress_rcIconPaddingTop:I

    invoke-static {p1, v1}, Lcom/tamsiree/rxkit/RxImageTool;->dp2px(Landroid/content/Context;F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {p2, v0, v2}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->iconPaddingTop:I

    .line 85
    sget v0, Lcom/tamsiree/rxui/R$styleable;->RxIconRoundProgress_rcIconPaddingBottom:I

    invoke-static {p1, v1}, Lcom/tamsiree/rxkit/RxImageTool;->dp2px(Landroid/content/Context;F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p2, v0, v1}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->iconPaddingBottom:I

    .line 87
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/tamsiree/rxui/R$color;->round_corner_progress_bar_background_default:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    .line 88
    sget v0, Lcom/tamsiree/rxui/R$styleable;->RxIconRoundProgress_rcIconBackgroundColor:I

    invoke-virtual {p2, v0, p1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p1

    iput p1, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->colorIconBackground:I

    .line 90
    invoke-virtual {p2}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method

.method protected initView()V
    .locals 1

    .line 95
    sget v0, Lcom/tamsiree/rxui/R$id;->iv_progress_icon:I

    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->ivProgressIcon:Landroid/widget/ImageView;

    .line 96
    sget v0, Lcom/tamsiree/rxui/R$id;->ll_icon:I

    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->llIcon:Landroid/widget/LinearLayout;

    .line 97
    iget-object v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->ivProgressIcon:Landroid/widget/ImageView;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 102
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    .line 103
    sget v0, Lcom/tamsiree/rxui/R$id;->iv_progress_icon:I

    if-ne p1, v0, :cond_0

    iget-object p1, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->iconClickListener:Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress$OnIconClickListener;

    if-eqz p1, :cond_0

    .line 104
    invoke-interface {p1}, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress$OnIconClickListener;->onIconClick()V

    :cond_0
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 0

    .line 356
    invoke-super {p0, p1}, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->onDraw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method protected onLayout(ZIIII)V
    .locals 0

    .line 361
    invoke-super/range {p0 .. p5}, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->onLayout(ZIIII)V

    return-void
.end method

.method protected onMeasure(II)V
    .locals 0

    .line 371
    invoke-super {p0, p1, p2}, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->onMeasure(II)V

    return-void
.end method

.method protected onRestoreInstanceState(Landroid/os/Parcelable;)V
    .locals 1

    .line 274
    instance-of v0, p1, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress$SavedState;

    if-nez v0, :cond_0

    .line 275
    invoke-super {p0, p1}, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    return-void

    .line 279
    :cond_0
    check-cast p1, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress$SavedState;

    .line 280
    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress$SavedState;->getSuperState()Landroid/os/Parcelable;

    move-result-object v0

    invoke-super {p0, v0}, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    .line 282
    iget v0, p1, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress$SavedState;->iconResource:I

    iput v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->iconResource:I

    .line 283
    iget v0, p1, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress$SavedState;->iconSize:I

    iput v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->iconSize:I

    .line 284
    iget v0, p1, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress$SavedState;->iconWidth:I

    iput v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->iconWidth:I

    .line 285
    iget v0, p1, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress$SavedState;->iconHeight:I

    iput v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->iconHeight:I

    .line 286
    iget v0, p1, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress$SavedState;->iconPadding:I

    iput v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->iconPadding:I

    .line 287
    iget v0, p1, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress$SavedState;->iconPaddingLeft:I

    iput v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->iconPaddingLeft:I

    .line 288
    iget v0, p1, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress$SavedState;->iconPaddingRight:I

    iput v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->iconPaddingRight:I

    .line 289
    iget v0, p1, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress$SavedState;->iconPaddingTop:I

    iput v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->iconPaddingTop:I

    .line 290
    iget v0, p1, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress$SavedState;->iconPaddingBottom:I

    iput v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->iconPaddingBottom:I

    .line 291
    iget p1, p1, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress$SavedState;->colorIconBackground:I

    iput p1, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->colorIconBackground:I

    return-void
.end method

.method protected onSaveInstanceState()Landroid/os/Parcelable;
    .locals 2

    .line 254
    invoke-super {p0}, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->onSaveInstanceState()Landroid/os/Parcelable;

    move-result-object v0

    .line 255
    new-instance v1, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress$SavedState;

    invoke-direct {v1, v0}, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress$SavedState;-><init>(Landroid/os/Parcelable;)V

    .line 257
    iget v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->iconResource:I

    iput v0, v1, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress$SavedState;->iconResource:I

    .line 258
    iget v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->iconSize:I

    iput v0, v1, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress$SavedState;->iconSize:I

    .line 259
    iget v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->iconWidth:I

    iput v0, v1, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress$SavedState;->iconWidth:I

    .line 260
    iget v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->iconHeight:I

    iput v0, v1, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress$SavedState;->iconHeight:I

    .line 262
    iget v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->iconPadding:I

    iput v0, v1, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress$SavedState;->iconPadding:I

    .line 263
    iget v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->iconPaddingLeft:I

    iput v0, v1, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress$SavedState;->iconPaddingLeft:I

    .line 264
    iget v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->iconPaddingRight:I

    iput v0, v1, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress$SavedState;->iconPaddingRight:I

    .line 266
    iget v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->iconPaddingTop:I

    iput v0, v1, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress$SavedState;->iconPaddingTop:I

    .line 267
    iget v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->iconPaddingBottom:I

    iput v0, v1, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress$SavedState;->iconPaddingBottom:I

    .line 268
    iget v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->colorIconBackground:I

    iput v0, v1, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress$SavedState;->colorIconBackground:I

    return-object v1
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 366
    invoke-super {p0, p1, p2, p3, p4}, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;->onSizeChanged(IIII)V

    return-void
.end method

.method protected onViewDraw()V
    .locals 0

    .line 134
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->drawImageIcon()V

    .line 135
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->drawImageIconSize()V

    .line 136
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->drawImageIconPadding()V

    .line 137
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->drawIconBackgroundColor()V

    return-void
.end method

.method public setIconBackgroundColor(I)V
    .locals 0

    .line 248
    iput p1, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->colorIconBackground:I

    .line 249
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->drawIconBackgroundColor()V

    return-void
.end method

.method public setIconImageResource(I)V
    .locals 0

    .line 173
    iput p1, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->iconResource:I

    .line 174
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->drawImageIcon()V

    return-void
.end method

.method public setIconPadding(I)V
    .locals 0

    if-ltz p1, :cond_0

    .line 194
    iput p1, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->iconPadding:I

    .line 196
    :cond_0
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->drawImageIconPadding()V

    return-void
.end method

.method public setIconPaddingBottom(I)V
    .locals 0

    if-lez p1, :cond_0

    .line 238
    iput p1, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->iconPaddingBottom:I

    .line 240
    :cond_0
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->drawImageIconPadding()V

    return-void
.end method

.method public setIconPaddingLeft(I)V
    .locals 0

    if-lez p1, :cond_0

    .line 205
    iput p1, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->iconPaddingLeft:I

    .line 207
    :cond_0
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->drawImageIconPadding()V

    return-void
.end method

.method public setIconPaddingRight(I)V
    .locals 0

    if-lez p1, :cond_0

    .line 216
    iput p1, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->iconPaddingRight:I

    .line 218
    :cond_0
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->drawImageIconPadding()V

    return-void
.end method

.method public setIconPaddingTop(I)V
    .locals 0

    if-lez p1, :cond_0

    .line 227
    iput p1, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->iconPaddingTop:I

    .line 229
    :cond_0
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->drawImageIconPadding()V

    return-void
.end method

.method public setIconSize(I)V
    .locals 0

    if-ltz p1, :cond_0

    .line 183
    iput p1, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->iconSize:I

    .line 185
    :cond_0
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->drawImageIconSize()V

    return-void
.end method

.method public setOnIconClickListener(Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress$OnIconClickListener;)V
    .locals 0

    .line 109
    iput-object p1, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;->iconClickListener:Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress$OnIconClickListener;

    return-void
.end method
