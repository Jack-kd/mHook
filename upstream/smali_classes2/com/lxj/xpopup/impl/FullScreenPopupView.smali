.class public Lcom/lxj/xpopup/impl/FullScreenPopupView;
.super Lcom/lxj/xpopup/core/CenterPopupView;
.source "FullScreenPopupView.java"


# instance fields
.field paint:Landroid/graphics/Paint;

.field shadowRect:Landroid/graphics/Rect;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 29
    invoke-direct {p0, p1}, Lcom/lxj/xpopup/core/CenterPopupView;-><init>(Landroid/content/Context;)V

    .line 70
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/lxj/xpopup/impl/FullScreenPopupView;->paint:Landroid/graphics/Paint;

    return-void
.end method


# virtual methods
.method protected applySize(Z)V
    .locals 4

    .line 55
    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/FullScreenPopupView;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "window"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Display;->getRotation()I

    move-result v0

    .line 56
    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/FullScreenPopupView;->getPopupContentView()Landroid/view/View;

    move-result-object v1

    .line 57
    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v3, 0x30

    .line 58
    iput v3, v2, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 59
    invoke-virtual {v1, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v2, 0x0

    if-nez p1, :cond_1

    .line 61
    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/FullScreenPopupView;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/lxj/xpopup/util/XPopupUtils;->isNavBarVisible(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    move p1, v2

    goto :goto_1

    :cond_1
    :goto_0
    invoke-static {}, Lcom/lxj/xpopup/util/XPopupUtils;->getNavBarHeight()I

    move-result p1

    :goto_1
    if-nez v0, :cond_2

    .line 63
    invoke-virtual {v1}, Landroid/view/View;->getPaddingLeft()I

    move-result v0

    invoke-virtual {v1}, Landroid/view/View;->getPaddingTop()I

    move-result v2

    invoke-virtual {v1}, Landroid/view/View;->getPaddingRight()I

    move-result v3

    invoke-virtual {v1, v0, v2, v3, p1}, Landroid/view/View;->setPadding(IIII)V

    return-void

    :cond_2
    const/4 p1, 0x1

    if-eq v0, p1, :cond_4

    const/4 p1, 0x3

    if-ne v0, p1, :cond_3

    goto :goto_2

    :cond_3
    return-void

    .line 66
    :cond_4
    :goto_2
    invoke-virtual {v1}, Landroid/view/View;->getPaddingLeft()I

    move-result p1

    invoke-virtual {v1}, Landroid/view/View;->getPaddingTop()I

    move-result v0

    invoke-virtual {v1}, Landroid/view/View;->getPaddingRight()I

    move-result v3

    invoke-virtual {v1, p1, v0, v3, v2}, Landroid/view/View;->setPadding(IIII)V

    return-void
.end method

.method protected dispatchDraw(Landroid/graphics/Canvas;)V
    .locals 4

    .line 75
    invoke-super {p0, p1}, Lcom/lxj/xpopup/core/CenterPopupView;->dispatchDraw(Landroid/graphics/Canvas;)V

    .line 76
    iget-object v0, p0, Lcom/lxj/xpopup/impl/FullScreenPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->hasStatusBarShadow:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 77
    iget-object v0, p0, Lcom/lxj/xpopup/impl/FullScreenPopupView;->paint:Landroid/graphics/Paint;

    sget v1, Lcom/lxj/xpopup/XPopup;->statusBarShadowColor:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 78
    new-instance v0, Landroid/graphics/Rect;

    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/FullScreenPopupView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/lxj/xpopup/util/XPopupUtils;->getWindowWidth(Landroid/content/Context;)I

    move-result v1

    invoke-static {}, Lcom/lxj/xpopup/util/XPopupUtils;->getStatusBarHeight()I

    move-result v2

    const/4 v3, 0x0

    invoke-direct {v0, v3, v3, v1, v2}, Landroid/graphics/Rect;-><init>(IIII)V

    iput-object v0, p0, Lcom/lxj/xpopup/impl/FullScreenPopupView;->shadowRect:Landroid/graphics/Rect;

    .line 79
    iget-object v1, p0, Lcom/lxj/xpopup/impl/FullScreenPopupView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    :cond_0
    return-void
.end method

.method protected getMaxWidth()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method protected getPopupAnimator()Lcom/lxj/xpopup/animator/PopupAnimator;
    .locals 3

    .line 91
    new-instance v0, Lcom/lxj/xpopup/animator/TranslateAnimator;

    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/FullScreenPopupView;->getPopupContentView()Landroid/view/View;

    move-result-object v1

    sget-object v2, Lcom/lxj/xpopup/enums/PopupAnimation;->TranslateFromBottom:Lcom/lxj/xpopup/enums/PopupAnimation;

    invoke-direct {v0, v1, v2}, Lcom/lxj/xpopup/animator/TranslateAnimator;-><init>(Landroid/view/View;Lcom/lxj/xpopup/enums/PopupAnimation;)V

    return-object v0
.end method

.method protected initPopupContent()V
    .locals 2

    .line 39
    invoke-super {p0}, Lcom/lxj/xpopup/core/CenterPopupView;->initPopupContent()V

    .line 40
    iget-object v0, p0, Lcom/lxj/xpopup/impl/FullScreenPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    iput-object v1, v0, Lcom/lxj/xpopup/core/PopupInfo;->hasShadowBg:Ljava/lang/Boolean;

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .line 85
    invoke-super {p0}, Lcom/lxj/xpopup/core/CenterPopupView;->onDetachedFromWindow()V

    const/4 v0, 0x0

    .line 86
    iput-object v0, p0, Lcom/lxj/xpopup/impl/FullScreenPopupView;->paint:Landroid/graphics/Paint;

    return-void
.end method

.method public onNavigationBarChange(Z)V
    .locals 1

    if-nez p1, :cond_0

    .line 46
    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/FullScreenPopupView;->applyFull()V

    .line 47
    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/FullScreenPopupView;->getPopupContentView()Landroid/view/View;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0, v0, v0, v0}, Landroid/view/View;->setPadding(IIII)V

    return-void

    :cond_0
    const/4 p1, 0x1

    .line 49
    invoke-virtual {p0, p1}, Lcom/lxj/xpopup/impl/FullScreenPopupView;->applySize(Z)V

    return-void
.end method
