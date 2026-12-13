.class public Lcom/lxj/xpopup/core/PositionPopupView;
.super Lcom/lxj/xpopup/core/BasePopupView;
.source "PositionPopupView.java"


# instance fields
.field attachPopupContainer:Lcom/lxj/xpopup/widget/PartShadowContainer;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    .line 26
    invoke-direct {p0, p1}, Lcom/lxj/xpopup/core/BasePopupView;-><init>(Landroid/content/Context;)V

    .line 27
    sget p1, Lcom/lxj/xpopup/R$id;->attachPopupContainer:I

    invoke-virtual {p0, p1}, Lcom/lxj/xpopup/core/PositionPopupView;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/lxj/xpopup/widget/PartShadowContainer;

    iput-object p1, p0, Lcom/lxj/xpopup/core/PositionPopupView;->attachPopupContainer:Lcom/lxj/xpopup/widget/PartShadowContainer;

    .line 29
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/PositionPopupView;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    invoke-virtual {p0}, Lcom/lxj/xpopup/core/PositionPopupView;->getImplLayoutId()I

    move-result v0

    iget-object v1, p0, Lcom/lxj/xpopup/core/PositionPopupView;->attachPopupContainer:Lcom/lxj/xpopup/widget/PartShadowContainer;

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 30
    iget-object v0, p0, Lcom/lxj/xpopup/core/PositionPopupView;->attachPopupContainer:Lcom/lxj/xpopup/widget/PartShadowContainer;

    invoke-virtual {v0, p1}, Lcom/lxj/xpopup/widget/PartShadowContainer;->addView(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method protected getPopupAnimator()Lcom/lxj/xpopup/animator/PopupAnimator;
    .locals 3

    .line 57
    new-instance v0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;

    invoke-virtual {p0}, Lcom/lxj/xpopup/core/PositionPopupView;->getPopupContentView()Landroid/view/View;

    move-result-object v1

    sget-object v2, Lcom/lxj/xpopup/enums/PopupAnimation;->ScaleAlphaFromCenter:Lcom/lxj/xpopup/enums/PopupAnimation;

    invoke-direct {v0, v1, v2}, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;-><init>(Landroid/view/View;Lcom/lxj/xpopup/enums/PopupAnimation;)V

    return-object v0
.end method

.method protected getPopupLayoutId()I
    .locals 1

    .line 35
    sget v0, Lcom/lxj/xpopup/R$layout;->_xpopup_attach_popup_view:I

    return v0
.end method

.method protected initPopupContent()V
    .locals 4

    .line 40
    invoke-super {p0}, Lcom/lxj/xpopup/core/BasePopupView;->initPopupContent()V

    .line 41
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/PositionPopupView;->getPopupContentView()Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {p0}, Lcom/lxj/xpopup/core/PositionPopupView;->getMaxWidth()I

    move-result v1

    invoke-virtual {p0}, Lcom/lxj/xpopup/core/PositionPopupView;->getMaxHeight()I

    move-result v2

    new-instance v3, Lcom/lxj/xpopup/core/PositionPopupView$1;

    invoke-direct {v3, p0}, Lcom/lxj/xpopup/core/PositionPopupView$1;-><init>(Lcom/lxj/xpopup/core/PositionPopupView;)V

    invoke-static {v0, v1, v2, v3}, Lcom/lxj/xpopup/util/XPopupUtils;->applyPopupSize(Landroid/view/ViewGroup;IILjava/lang/Runnable;)V

    return-void
.end method
