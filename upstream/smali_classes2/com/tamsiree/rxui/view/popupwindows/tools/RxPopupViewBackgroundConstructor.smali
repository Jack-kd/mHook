.class Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewBackgroundConstructor;
.super Ljava/lang/Object;
.source "RxPopupViewBackgroundConstructor.java"


# direct methods
.method constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static getTintedDrawable(Landroid/content/Context;II)Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 131
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 133
    invoke-virtual {p0, p2}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    :cond_0
    return-object p0
.end method

.method static setBackground(Landroid/view/View;Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;)V
    .locals 2

    .line 23
    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->hideArrow()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 24
    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->getBackgroundColor()I

    move-result p1

    invoke-static {p0, p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewBackgroundConstructor;->setToolTipNoArrowBackground(Landroid/view/View;I)V

    return-void

    .line 29
    :cond_0
    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->getPosition()I

    move-result v0

    if-eqz v0, :cond_4

    const/4 v1, 0x1

    if-eq v0, v1, :cond_3

    const/4 v1, 0x3

    if-eq v0, v1, :cond_2

    const/4 v1, 0x4

    if-eq v0, v1, :cond_1

    return-void

    .line 40
    :cond_1
    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->getBackgroundColor()I

    move-result p1

    invoke-static {p0, p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewBackgroundConstructor;->setToolTipRightToBackground(Landroid/view/View;I)V

    return-void

    .line 37
    :cond_2
    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->getBackgroundColor()I

    move-result p1

    invoke-static {p0, p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewBackgroundConstructor;->setToolTipLeftToBackground(Landroid/view/View;I)V

    return-void

    .line 34
    :cond_3
    invoke-static {p0, p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewBackgroundConstructor;->setToolTipBelowBackground(Landroid/view/View;Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;)V

    return-void

    .line 31
    :cond_4
    invoke-static {p0, p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewBackgroundConstructor;->setToolTipAboveBackground(Landroid/view/View;Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;)V

    return-void
.end method

.method private static setTipBackground(Landroid/view/View;II)V
    .locals 1

    .line 115
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1, p2}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewBackgroundConstructor;->getTintedDrawable(Landroid/content/Context;II)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 117
    invoke-static {p0, p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewBackgroundConstructor;->setViewBackground(Landroid/view/View;Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method private static setToolTipAboveBackground(Landroid/view/View;Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;)V
    .locals 2

    .line 49
    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->getAlign()I

    move-result v0

    if-eqz v0, :cond_4

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    return-void

    .line 62
    :cond_0
    invoke-static {}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewTool;->isRtl()Z

    move-result v0

    if-nez v0, :cond_1

    sget v0, Lcom/tamsiree/rxui/R$drawable;->tooltip_arrow_down_right:I

    goto :goto_0

    :cond_1
    sget v0, Lcom/tamsiree/rxui/R$drawable;->tooltip_arrow_down_left:I

    .line 65
    :goto_0
    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->getBackgroundColor()I

    move-result p1

    .line 61
    invoke-static {p0, v0, p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewBackgroundConstructor;->setTipBackground(Landroid/view/View;II)V

    return-void

    .line 55
    :cond_2
    invoke-static {}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewTool;->isRtl()Z

    move-result v0

    if-nez v0, :cond_3

    sget v0, Lcom/tamsiree/rxui/R$drawable;->tooltip_arrow_down_left:I

    goto :goto_1

    :cond_3
    sget v0, Lcom/tamsiree/rxui/R$drawable;->tooltip_arrow_down_right:I

    .line 58
    :goto_1
    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->getBackgroundColor()I

    move-result p1

    .line 54
    invoke-static {p0, v0, p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewBackgroundConstructor;->setTipBackground(Landroid/view/View;II)V

    return-void

    .line 51
    :cond_4
    sget v0, Lcom/tamsiree/rxui/R$drawable;->tooltip_arrow_down:I

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->getBackgroundColor()I

    move-result p1

    invoke-static {p0, v0, p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewBackgroundConstructor;->setTipBackground(Landroid/view/View;II)V

    return-void
.end method

.method private static setToolTipBelowBackground(Landroid/view/View;Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;)V
    .locals 2

    .line 74
    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->getAlign()I

    move-result v0

    if-eqz v0, :cond_4

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    return-void

    .line 87
    :cond_0
    invoke-static {}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewTool;->isRtl()Z

    move-result v0

    if-nez v0, :cond_1

    sget v0, Lcom/tamsiree/rxui/R$drawable;->tooltip_arrow_up_right:I

    goto :goto_0

    :cond_1
    sget v0, Lcom/tamsiree/rxui/R$drawable;->tooltip_arrow_up_left:I

    .line 90
    :goto_0
    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->getBackgroundColor()I

    move-result p1

    .line 86
    invoke-static {p0, v0, p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewBackgroundConstructor;->setTipBackground(Landroid/view/View;II)V

    return-void

    .line 80
    :cond_2
    invoke-static {}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewTool;->isRtl()Z

    move-result v0

    if-nez v0, :cond_3

    sget v0, Lcom/tamsiree/rxui/R$drawable;->tooltip_arrow_up_left:I

    goto :goto_1

    :cond_3
    sget v0, Lcom/tamsiree/rxui/R$drawable;->tooltip_arrow_up_right:I

    .line 83
    :goto_1
    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->getBackgroundColor()I

    move-result p1

    .line 79
    invoke-static {p0, v0, p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewBackgroundConstructor;->setTipBackground(Landroid/view/View;II)V

    return-void

    .line 76
    :cond_4
    sget v0, Lcom/tamsiree/rxui/R$drawable;->tooltip_arrow_up:I

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->getBackgroundColor()I

    move-result p1

    invoke-static {p0, v0, p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewBackgroundConstructor;->setTipBackground(Landroid/view/View;II)V

    return-void
.end method

.method private static setToolTipLeftToBackground(Landroid/view/View;I)V
    .locals 1

    .line 99
    invoke-static {}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewTool;->isRtl()Z

    move-result v0

    if-nez v0, :cond_0

    sget v0, Lcom/tamsiree/rxui/R$drawable;->tooltip_arrow_right:I

    goto :goto_0

    :cond_0
    sget v0, Lcom/tamsiree/rxui/R$drawable;->tooltip_arrow_left:I

    :goto_0
    invoke-static {p0, v0, p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewBackgroundConstructor;->setTipBackground(Landroid/view/View;II)V

    return-void
.end method

.method private static setToolTipNoArrowBackground(Landroid/view/View;I)V
    .locals 1

    .line 111
    sget v0, Lcom/tamsiree/rxui/R$drawable;->tooltip_no_arrow:I

    invoke-static {p0, v0, p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewBackgroundConstructor;->setTipBackground(Landroid/view/View;II)V

    return-void
.end method

.method private static setToolTipRightToBackground(Landroid/view/View;I)V
    .locals 1

    .line 105
    invoke-static {}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewTool;->isRtl()Z

    move-result v0

    if-nez v0, :cond_0

    sget v0, Lcom/tamsiree/rxui/R$drawable;->tooltip_arrow_left:I

    goto :goto_0

    :cond_0
    sget v0, Lcom/tamsiree/rxui/R$drawable;->tooltip_arrow_right:I

    :goto_0
    invoke-static {p0, v0, p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewBackgroundConstructor;->setTipBackground(Landroid/view/View;II)V

    return-void
.end method

.method private static setViewBackground(Landroid/view/View;Landroid/graphics/drawable/Drawable;)V
    .locals 0

    .line 122
    invoke-virtual {p0, p1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method
