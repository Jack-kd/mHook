.class public Lcom/lxj/xpopup/core/PopupInfo;
.super Ljava/lang/Object;
.source "PopupInfo.java"


# instance fields
.field public atView:Landroid/view/View;

.field public autoDismiss:Ljava/lang/Boolean;

.field public autoFocusEditText:Z

.field public autoOpenSoftInput:Ljava/lang/Boolean;

.field public customAnimator:Lcom/lxj/xpopup/animator/PopupAnimator;

.field public decorView:Landroid/view/ViewGroup;

.field public enableDrag:Ljava/lang/Boolean;

.field public hasShadowBg:Ljava/lang/Boolean;

.field public hasStatusBarShadow:Ljava/lang/Boolean;

.field public isCenterHorizontal:Z

.field public isDarkTheme:Z

.field public isDismissOnBackPressed:Ljava/lang/Boolean;

.field public isDismissOnTouchOutside:Ljava/lang/Boolean;

.field public isMoveUpToKeyboard:Ljava/lang/Boolean;

.field public isRequestFocus:Z

.field public maxHeight:I

.field public maxWidth:I

.field public offsetX:I

.field public offsetY:I

.field public popupAnimation:Lcom/lxj/xpopup/enums/PopupAnimation;

.field public popupPosition:Lcom/lxj/xpopup/enums/PopupPosition;

.field public popupType:Lcom/lxj/xpopup/enums/PopupType;

.field public touchPoint:Landroid/graphics/PointF;

.field public watchView:Landroid/view/View;

.field public xPopupCallback:Lcom/lxj/xpopup/interfaces/XPopupCallback;


# direct methods
.method public constructor <init>()V
    .locals 5

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 17
    iput-object v0, p0, Lcom/lxj/xpopup/core/PopupInfo;->popupType:Lcom/lxj/xpopup/enums/PopupType;

    const/4 v1, 0x1

    .line 18
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    iput-object v2, p0, Lcom/lxj/xpopup/core/PopupInfo;->isDismissOnBackPressed:Ljava/lang/Boolean;

    .line 19
    iput-object v2, p0, Lcom/lxj/xpopup/core/PopupInfo;->isDismissOnTouchOutside:Ljava/lang/Boolean;

    .line 20
    iput-object v2, p0, Lcom/lxj/xpopup/core/PopupInfo;->autoDismiss:Ljava/lang/Boolean;

    .line 21
    iput-object v2, p0, Lcom/lxj/xpopup/core/PopupInfo;->hasShadowBg:Ljava/lang/Boolean;

    .line 22
    iput-object v0, p0, Lcom/lxj/xpopup/core/PopupInfo;->atView:Landroid/view/View;

    .line 23
    iput-object v0, p0, Lcom/lxj/xpopup/core/PopupInfo;->watchView:Landroid/view/View;

    .line 25
    iput-object v0, p0, Lcom/lxj/xpopup/core/PopupInfo;->popupAnimation:Lcom/lxj/xpopup/enums/PopupAnimation;

    .line 26
    iput-object v0, p0, Lcom/lxj/xpopup/core/PopupInfo;->customAnimator:Lcom/lxj/xpopup/animator/PopupAnimator;

    .line 27
    iput-object v0, p0, Lcom/lxj/xpopup/core/PopupInfo;->touchPoint:Landroid/graphics/PointF;

    const/4 v3, 0x0

    .line 30
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    iput-object v4, p0, Lcom/lxj/xpopup/core/PopupInfo;->autoOpenSoftInput:Ljava/lang/Boolean;

    .line 34
    iput-object v2, p0, Lcom/lxj/xpopup/core/PopupInfo;->isMoveUpToKeyboard:Ljava/lang/Boolean;

    .line 35
    iput-object v0, p0, Lcom/lxj/xpopup/core/PopupInfo;->popupPosition:Lcom/lxj/xpopup/enums/PopupPosition;

    .line 36
    iput-object v4, p0, Lcom/lxj/xpopup/core/PopupInfo;->hasStatusBarShadow:Ljava/lang/Boolean;

    .line 38
    iput-object v2, p0, Lcom/lxj/xpopup/core/PopupInfo;->enableDrag:Ljava/lang/Boolean;

    .line 39
    iput-boolean v3, p0, Lcom/lxj/xpopup/core/PopupInfo;->isCenterHorizontal:Z

    .line 40
    iput-boolean v1, p0, Lcom/lxj/xpopup/core/PopupInfo;->isRequestFocus:Z

    .line 41
    iput-boolean v1, p0, Lcom/lxj/xpopup/core/PopupInfo;->autoFocusEditText:Z

    .line 43
    iput-boolean v3, p0, Lcom/lxj/xpopup/core/PopupInfo;->isDarkTheme:Z

    return-void
.end method


# virtual methods
.method public getAtView()Landroid/view/View;
    .locals 1

    .line 46
    iget-object v0, p0, Lcom/lxj/xpopup/core/PopupInfo;->atView:Landroid/view/View;

    return-object v0
.end method
