.class public Lcom/lxj/xpopup/core/HorizontalAttachPopupView;
.super Lcom/lxj/xpopup/core/AttachPopupView;
.source "HorizontalAttachPopupView.java"


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 21
    invoke-direct {p0, p1}, Lcom/lxj/xpopup/core/AttachPopupView;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method private isShowLeftToTarget()Z
    .locals 2

    .line 74
    iget-boolean v0, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->isShowLeft:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->popupPosition:Lcom/lxj/xpopup/enums/PopupPosition;

    sget-object v1, Lcom/lxj/xpopup/enums/PopupPosition;->Left:Lcom/lxj/xpopup/enums/PopupPosition;

    if-ne v0, v1, :cond_1

    :cond_0
    iget-object v0, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->popupPosition:Lcom/lxj/xpopup/enums/PopupPosition;

    sget-object v1, Lcom/lxj/xpopup/enums/PopupPosition;->Right:Lcom/lxj/xpopup/enums/PopupPosition;

    if-eq v0, v1, :cond_1

    const/4 v0, 0x1

    return v0

    :cond_1
    const/4 v0, 0x0

    return v0
.end method


# virtual methods
.method protected doAttach()V
    .locals 11

    .line 44
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->getPopupContentView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getMeasuredWidth()I

    move-result v0

    .line 45
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->getPopupContentView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getMeasuredHeight()I

    move-result v1

    .line 47
    iget-object v2, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v2, v2, Lcom/lxj/xpopup/core/PopupInfo;->touchPoint:Landroid/graphics/PointF;

    const/4 v3, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x2

    if-eqz v2, :cond_2

    .line 49
    iget-object v2, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v2, v2, Lcom/lxj/xpopup/core/PopupInfo;->touchPoint:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->x:F

    invoke-virtual {p0}, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-static {v6}, Lcom/lxj/xpopup/util/XPopupUtils;->getWindowWidth(Landroid/content/Context;)I

    move-result v6

    div-int/2addr v6, v5

    int-to-float v5, v6

    cmpl-float v2, v2, v5

    if-lez v2, :cond_0

    move v3, v4

    :cond_0
    iput-boolean v3, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->isShowLeft:Z

    .line 52
    invoke-direct {p0}, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->isShowLeftToTarget()Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object v2, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v2, v2, Lcom/lxj/xpopup/core/PopupInfo;->touchPoint:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->x:F

    int-to-float v0, v0

    sub-float/2addr v2, v0

    iget v0, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->defaultOffsetX:I

    int-to-float v0, v0

    sub-float/2addr v2, v0

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->touchPoint:Landroid/graphics/PointF;

    iget v0, v0, Landroid/graphics/PointF;->x:F

    iget v2, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->defaultOffsetX:I

    int-to-float v2, v2

    add-float/2addr v2, v0

    .line 53
    :goto_0
    iget-object v0, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->touchPoint:Landroid/graphics/PointF;

    iget v0, v0, Landroid/graphics/PointF;->y:F

    int-to-float v1, v1

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float/2addr v1, v3

    sub-float/2addr v0, v1

    iget v1, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->defaultOffsetY:I

    int-to-float v1, v1

    add-float/2addr v0, v1

    goto :goto_2

    .line 57
    :cond_2
    new-array v2, v5, [I

    .line 58
    iget-object v6, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    invoke-virtual {v6}, Lcom/lxj/xpopup/core/PopupInfo;->getAtView()Landroid/view/View;

    move-result-object v6

    invoke-virtual {v6, v2}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 59
    new-instance v6, Landroid/graphics/Rect;

    aget v7, v2, v3

    aget v8, v2, v4

    iget-object v9, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    invoke-virtual {v9}, Lcom/lxj/xpopup/core/PopupInfo;->getAtView()Landroid/view/View;

    move-result-object v9

    invoke-virtual {v9}, Landroid/view/View;->getMeasuredWidth()I

    move-result v9

    add-int/2addr v9, v7

    aget v2, v2, v4

    iget-object v10, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    .line 60
    invoke-virtual {v10}, Lcom/lxj/xpopup/core/PopupInfo;->getAtView()Landroid/view/View;

    move-result-object v10

    invoke-virtual {v10}, Landroid/view/View;->getMeasuredHeight()I

    move-result v10

    add-int/2addr v2, v10

    invoke-direct {v6, v7, v8, v9, v2}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 62
    iget v2, v6, Landroid/graphics/Rect;->left:I

    iget v7, v6, Landroid/graphics/Rect;->right:I

    add-int/2addr v2, v7

    div-int/2addr v2, v5

    .line 64
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-static {v7}, Lcom/lxj/xpopup/util/XPopupUtils;->getWindowWidth(Landroid/content/Context;)I

    move-result v7

    div-int/2addr v7, v5

    if-le v2, v7, :cond_3

    move v3, v4

    :cond_3
    iput-boolean v3, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->isShowLeft:Z

    .line 66
    invoke-direct {p0}, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->isShowLeftToTarget()Z

    move-result v2

    if-eqz v2, :cond_4

    iget v2, v6, Landroid/graphics/Rect;->left:I

    sub-int/2addr v2, v0

    iget v0, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->defaultOffsetX:I

    add-int/2addr v2, v0

    int-to-float v0, v2

    goto :goto_1

    :cond_4
    iget v0, v6, Landroid/graphics/Rect;->right:I

    iget v2, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->defaultOffsetX:I

    add-int/2addr v0, v2

    int-to-float v0, v0

    :goto_1
    move v2, v0

    .line 67
    iget v0, v6, Landroid/graphics/Rect;->top:I

    invoke-virtual {v6}, Landroid/graphics/Rect;->height()I

    move-result v3

    sub-int/2addr v3, v1

    div-int/2addr v3, v5

    add-int/2addr v0, v3

    iget v1, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->defaultOffsetY:I

    add-int/2addr v0, v1

    int-to-float v0, v0

    .line 69
    :goto_2
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->getPopupContentView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/view/View;->setTranslationX(F)V

    .line 70
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->getPopupContentView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setTranslationY(F)V

    return-void
.end method

.method protected getPopupAnimator()Lcom/lxj/xpopup/animator/PopupAnimator;
    .locals 3

    .line 81
    invoke-direct {p0}, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->isShowLeftToTarget()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 82
    new-instance v0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;

    invoke-virtual {p0}, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->getPopupContentView()Landroid/view/View;

    move-result-object v1

    sget-object v2, Lcom/lxj/xpopup/enums/PopupAnimation;->ScrollAlphaFromRight:Lcom/lxj/xpopup/enums/PopupAnimation;

    invoke-direct {v0, v1, v2}, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;-><init>(Landroid/view/View;Lcom/lxj/xpopup/enums/PopupAnimation;)V

    goto :goto_0

    .line 84
    :cond_0
    new-instance v0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;

    invoke-virtual {p0}, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->getPopupContentView()Landroid/view/View;

    move-result-object v1

    sget-object v2, Lcom/lxj/xpopup/enums/PopupAnimation;->ScrollAlphaFromLeft:Lcom/lxj/xpopup/enums/PopupAnimation;

    invoke-direct {v0, v1, v2}, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;-><init>(Landroid/view/View;Lcom/lxj/xpopup/enums/PopupAnimation;)V

    :goto_0
    const/4 v1, 0x1

    .line 86
    iput-boolean v1, v0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->isOnlyScaleX:Z

    return-object v0
.end method

.method protected initPopupContent()V
    .locals 2

    .line 26
    invoke-super {p0}, Lcom/lxj/xpopup/core/AttachPopupView;->initPopupContent()V

    .line 27
    iget-object v0, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->offsetY:I

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/lxj/xpopup/util/XPopupUtils;->dp2px(Landroid/content/Context;F)I

    move-result v0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->offsetY:I

    :goto_0
    iput v0, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->defaultOffsetY:I

    .line 28
    iget-object v0, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->offsetX:I

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->getContext()Landroid/content/Context;

    move-result-object v0

    const/high16 v1, 0x40800000    # 4.0f

    invoke-static {v0, v1}, Lcom/lxj/xpopup/util/XPopupUtils;->dp2px(Landroid/content/Context;F)I

    move-result v0

    goto :goto_1

    :cond_1
    iget-object v0, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->offsetX:I

    :goto_1
    iput v0, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->defaultOffsetX:I

    .line 29
    iget-object v0, p0, Lcom/lxj/xpopup/core/HorizontalAttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->hasShadowBg:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    return-void
.end method
