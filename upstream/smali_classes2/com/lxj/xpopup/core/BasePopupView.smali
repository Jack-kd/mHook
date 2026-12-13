.class public abstract Lcom/lxj/xpopup/core/BasePopupView;
.super Landroid/widget/FrameLayout;
.source "BasePopupView.java"

# interfaces
.implements Lcom/lxj/xpopup/util/navbar/OnNavigationBarListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/lxj/xpopup/core/BasePopupView$BackPressListener;,
        Lcom/lxj/xpopup/core/BasePopupView$ShowSoftInputTask;
    }
.end annotation


# static fields
.field private static stack:Ljava/util/Stack;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Stack<",
            "Lcom/lxj/xpopup/core/BasePopupView;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field dismissWithRunnable:Ljava/lang/Runnable;

.field private doAfterDismissTask:Ljava/lang/Runnable;

.field private doAfterShowTask:Ljava/lang/Runnable;

.field private hasMoveUp:Z

.field private isCreated:Z

.field protected popupContentAnimator:Lcom/lxj/xpopup/animator/PopupAnimator;

.field public popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

.field public popupStatus:Lcom/lxj/xpopup/enums/PopupStatus;

.field protected shadowBgAnimator:Lcom/lxj/xpopup/animator/ShadowBgAnimator;

.field private showSoftInputTask:Lcom/lxj/xpopup/core/BasePopupView$ShowSoftInputTask;

.field private touchSlop:I

.field private x:F

.field private y:F


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 45
    new-instance v0, Ljava/util/Stack;

    invoke-direct {v0}, Ljava/util/Stack;-><init>()V

    sput-object v0, Lcom/lxj/xpopup/core/BasePopupView;->stack:Ljava/util/Stack;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 54
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 50
    sget-object v0, Lcom/lxj/xpopup/enums/PopupStatus;->Dismiss:Lcom/lxj/xpopup/enums/PopupStatus;

    iput-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupStatus:Lcom/lxj/xpopup/enums/PopupStatus;

    const/4 v0, 0x0

    .line 51
    iput-boolean v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->isCreated:Z

    .line 122
    iput-boolean v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->hasMoveUp:Z

    .line 220
    new-instance v1, Lcom/lxj/xpopup/core/BasePopupView$4;

    invoke-direct {v1, p0}, Lcom/lxj/xpopup/core/BasePopupView$4;-><init>(Lcom/lxj/xpopup/core/BasePopupView;)V

    iput-object v1, p0, Lcom/lxj/xpopup/core/BasePopupView;->doAfterShowTask:Ljava/lang/Runnable;

    .line 499
    new-instance v1, Lcom/lxj/xpopup/core/BasePopupView$6;

    invoke-direct {v1, p0}, Lcom/lxj/xpopup/core/BasePopupView$6;-><init>(Lcom/lxj/xpopup/core/BasePopupView;)V

    iput-object v1, p0, Lcom/lxj/xpopup/core/BasePopupView;->doAfterDismissTask:Ljava/lang/Runnable;

    .line 55
    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v1

    iput v1, p0, Lcom/lxj/xpopup/core/BasePopupView;->touchSlop:I

    .line 56
    new-instance v1, Lcom/lxj/xpopup/animator/ShadowBgAnimator;

    invoke-direct {v1, p0}, Lcom/lxj/xpopup/animator/ShadowBgAnimator;-><init>(Landroid/view/View;)V

    iput-object v1, p0, Lcom/lxj/xpopup/core/BasePopupView;->shadowBgAnimator:Lcom/lxj/xpopup/animator/ShadowBgAnimator;

    .line 58
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->getPopupLayoutId()I

    move-result v1

    invoke-virtual {p1, v1, p0, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    const/4 v0, 0x0

    .line 60
    invoke-virtual {p1, v0}, Landroid/view/View;->setAlpha(F)V

    .line 61
    invoke-virtual {p0, p1}, Lcom/lxj/xpopup/core/BasePopupView;->addView(Landroid/view/View;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 65
    invoke-direct {p0, p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 50
    sget-object p1, Lcom/lxj/xpopup/enums/PopupStatus;->Dismiss:Lcom/lxj/xpopup/enums/PopupStatus;

    iput-object p1, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupStatus:Lcom/lxj/xpopup/enums/PopupStatus;

    const/4 p1, 0x0

    .line 51
    iput-boolean p1, p0, Lcom/lxj/xpopup/core/BasePopupView;->isCreated:Z

    .line 122
    iput-boolean p1, p0, Lcom/lxj/xpopup/core/BasePopupView;->hasMoveUp:Z

    .line 220
    new-instance p1, Lcom/lxj/xpopup/core/BasePopupView$4;

    invoke-direct {p1, p0}, Lcom/lxj/xpopup/core/BasePopupView$4;-><init>(Lcom/lxj/xpopup/core/BasePopupView;)V

    iput-object p1, p0, Lcom/lxj/xpopup/core/BasePopupView;->doAfterShowTask:Ljava/lang/Runnable;

    .line 499
    new-instance p1, Lcom/lxj/xpopup/core/BasePopupView$6;

    invoke-direct {p1, p0}, Lcom/lxj/xpopup/core/BasePopupView$6;-><init>(Lcom/lxj/xpopup/core/BasePopupView;)V

    iput-object p1, p0, Lcom/lxj/xpopup/core/BasePopupView;->doAfterDismissTask:Ljava/lang/Runnable;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 69
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 50
    sget-object p1, Lcom/lxj/xpopup/enums/PopupStatus;->Dismiss:Lcom/lxj/xpopup/enums/PopupStatus;

    iput-object p1, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupStatus:Lcom/lxj/xpopup/enums/PopupStatus;

    const/4 p1, 0x0

    .line 51
    iput-boolean p1, p0, Lcom/lxj/xpopup/core/BasePopupView;->isCreated:Z

    .line 122
    iput-boolean p1, p0, Lcom/lxj/xpopup/core/BasePopupView;->hasMoveUp:Z

    .line 220
    new-instance p1, Lcom/lxj/xpopup/core/BasePopupView$4;

    invoke-direct {p1, p0}, Lcom/lxj/xpopup/core/BasePopupView$4;-><init>(Lcom/lxj/xpopup/core/BasePopupView;)V

    iput-object p1, p0, Lcom/lxj/xpopup/core/BasePopupView;->doAfterShowTask:Ljava/lang/Runnable;

    .line 499
    new-instance p1, Lcom/lxj/xpopup/core/BasePopupView$6;

    invoke-direct {p1, p0}, Lcom/lxj/xpopup/core/BasePopupView$6;-><init>(Lcom/lxj/xpopup/core/BasePopupView;)V

    iput-object p1, p0, Lcom/lxj/xpopup/core/BasePopupView;->doAfterDismissTask:Ljava/lang/Runnable;

    return-void
.end method

.method static synthetic access$000(Lcom/lxj/xpopup/core/BasePopupView;)V
    .locals 0

    .line 44
    invoke-direct {p0}, Lcom/lxj/xpopup/core/BasePopupView;->collectAnimator()V

    return-void
.end method

.method static synthetic access$100(Lcom/lxj/xpopup/core/BasePopupView;)Z
    .locals 0

    .line 44
    iget-boolean p0, p0, Lcom/lxj/xpopup/core/BasePopupView;->hasMoveUp:Z

    return p0
.end method

.method static synthetic access$102(Lcom/lxj/xpopup/core/BasePopupView;Z)Z
    .locals 0

    .line 44
    iput-boolean p1, p0, Lcom/lxj/xpopup/core/BasePopupView;->hasMoveUp:Z

    return p1
.end method

.method static synthetic access$200()Ljava/util/Stack;
    .locals 1

    .line 44
    sget-object v0, Lcom/lxj/xpopup/core/BasePopupView;->stack:Ljava/util/Stack;

    return-object v0
.end method

.method private collectAnimator()V
    .locals 2

    .line 124
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupContentAnimator:Lcom/lxj/xpopup/animator/PopupAnimator;

    if-nez v0, :cond_2

    .line 126
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->customAnimator:Lcom/lxj/xpopup/animator/PopupAnimator;

    if-eqz v0, :cond_0

    .line 127
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->customAnimator:Lcom/lxj/xpopup/animator/PopupAnimator;

    iput-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupContentAnimator:Lcom/lxj/xpopup/animator/PopupAnimator;

    .line 128
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->getPopupContentView()Landroid/view/View;

    move-result-object v1

    iput-object v1, v0, Lcom/lxj/xpopup/animator/PopupAnimator;->targetView:Landroid/view/View;

    goto :goto_0

    .line 131
    :cond_0
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->genAnimatorByPopupType()Lcom/lxj/xpopup/animator/PopupAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupContentAnimator:Lcom/lxj/xpopup/animator/PopupAnimator;

    if-nez v0, :cond_1

    .line 133
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->getPopupAnimator()Lcom/lxj/xpopup/animator/PopupAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupContentAnimator:Lcom/lxj/xpopup/animator/PopupAnimator;

    .line 138
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->shadowBgAnimator:Lcom/lxj/xpopup/animator/ShadowBgAnimator;

    invoke-virtual {v0}, Lcom/lxj/xpopup/animator/ShadowBgAnimator;->initAnimator()V

    .line 139
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupContentAnimator:Lcom/lxj/xpopup/animator/PopupAnimator;

    if-eqz v0, :cond_2

    .line 140
    invoke-virtual {v0}, Lcom/lxj/xpopup/animator/PopupAnimator;->initAnimator()V

    :cond_2
    return-void
.end method


# virtual methods
.method protected applyDarkTheme()V
    .locals 0

    return-void
.end method

.method protected applyFull()V
    .locals 2

    .line 154
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, 0x0

    .line 155
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 156
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 157
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 158
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 159
    invoke-virtual {p0, v0}, Lcom/lxj/xpopup/core/BasePopupView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method protected applySize(Z)V
    .locals 4

    .line 162
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    .line 163
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "window"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/WindowManager;

    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Display;->getRotation()I

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez p1, :cond_1

    .line 164
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/lxj/xpopup/util/XPopupUtils;->isNavBarVisible(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    move p1, v3

    goto :goto_1

    :cond_1
    :goto_0
    move p1, v2

    :goto_1
    if-nez v1, :cond_3

    .line 166
    iput v3, v0, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 167
    iput v3, v0, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    if-eqz p1, :cond_2

    .line 168
    invoke-static {}, Lcom/lxj/xpopup/util/XPopupUtils;->getNavBarHeight()I

    move-result v3

    :cond_2
    iput v3, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    goto :goto_3

    :cond_3
    if-ne v1, v2, :cond_5

    .line 170
    iput v3, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    if-eqz p1, :cond_4

    .line 171
    invoke-static {}, Lcom/lxj/xpopup/util/XPopupUtils;->getNavBarHeight()I

    move-result p1

    goto :goto_2

    :cond_4
    move p1, v3

    :goto_2
    iput p1, v0, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 172
    iput v3, v0, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    goto :goto_3

    :cond_5
    const/4 v2, 0x3

    if-ne v1, v2, :cond_7

    .line 174
    iput v3, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 175
    iput v3, v0, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    if-eqz p1, :cond_6

    .line 176
    invoke-static {}, Lcom/lxj/xpopup/util/XPopupUtils;->getNavBarHeight()I

    move-result v3

    :cond_6
    iput v3, v0, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 178
    :cond_7
    :goto_3
    invoke-virtual {p0, v0}, Lcom/lxj/xpopup/core/BasePopupView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public delayDismiss(J)V
    .locals 3

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-gez v2, :cond_0

    move-wide p1, v0

    .line 480
    :cond_0
    new-instance v0, Lcom/lxj/xpopup/core/BasePopupView$5;

    invoke-direct {v0, p0}, Lcom/lxj/xpopup/core/BasePopupView$5;-><init>(Lcom/lxj/xpopup/core/BasePopupView;)V

    invoke-virtual {p0, v0, p1, p2}, Lcom/lxj/xpopup/core/BasePopupView;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public delayDismissWith(JLjava/lang/Runnable;)V
    .locals 0

    .line 489
    iput-object p3, p0, Lcom/lxj/xpopup/core/BasePopupView;->dismissWithRunnable:Ljava/lang/Runnable;

    .line 490
    invoke-virtual {p0, p1, p2}, Lcom/lxj/xpopup/core/BasePopupView;->delayDismiss(J)V

    return-void
.end method

.method public dismiss()V
    .locals 2

    .line 470
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupStatus:Lcom/lxj/xpopup/enums/PopupStatus;

    sget-object v1, Lcom/lxj/xpopup/enums/PopupStatus;->Dismissing:Lcom/lxj/xpopup/enums/PopupStatus;

    if-eq v0, v1, :cond_2

    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupStatus:Lcom/lxj/xpopup/enums/PopupStatus;

    sget-object v1, Lcom/lxj/xpopup/enums/PopupStatus;->Dismiss:Lcom/lxj/xpopup/enums/PopupStatus;

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 471
    :cond_0
    sget-object v0, Lcom/lxj/xpopup/enums/PopupStatus;->Dismissing:Lcom/lxj/xpopup/enums/PopupStatus;

    iput-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupStatus:Lcom/lxj/xpopup/enums/PopupStatus;

    .line 472
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->autoOpenSoftInput:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {p0}, Lcom/lxj/xpopup/util/KeyboardUtils;->hideSoftInput(Landroid/view/View;)V

    .line 473
    :cond_1
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->clearFocus()V

    .line 474
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->doDismissAnimation()V

    .line 475
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->doAfterDismiss()V

    :cond_2
    :goto_0
    return-void
.end method

.method protected dismissOrHideSoftInput()V
    .locals 1

    .line 273
    sget v0, Lcom/lxj/xpopup/util/KeyboardUtils;->sDecorViewInvisibleHeightPre:I

    if-nez v0, :cond_0

    .line 274
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->dismiss()V

    return-void

    .line 276
    :cond_0
    invoke-static {p0}, Lcom/lxj/xpopup/util/KeyboardUtils;->hideSoftInput(Landroid/view/View;)V

    return-void
.end method

.method public dismissWith(Ljava/lang/Runnable;)V
    .locals 0

    .line 536
    iput-object p1, p0, Lcom/lxj/xpopup/core/BasePopupView;->dismissWithRunnable:Ljava/lang/Runnable;

    .line 537
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->dismiss()V

    return-void
.end method

.method protected doAfterDismiss()V
    .locals 3

    .line 494
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->autoOpenSoftInput:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, Lcom/lxj/xpopup/util/KeyboardUtils;->hideSoftInput(Landroid/view/View;)V

    .line 495
    :cond_0
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->doAfterDismissTask:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/lxj/xpopup/core/BasePopupView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 496
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->doAfterDismissTask:Ljava/lang/Runnable;

    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->getAnimationDuration()I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {p0, v0, v1, v2}, Lcom/lxj/xpopup/core/BasePopupView;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method protected doAfterShow()V
    .locals 3

    .line 216
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->doAfterShowTask:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/lxj/xpopup/core/BasePopupView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 217
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->doAfterShowTask:Ljava/lang/Runnable;

    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->getAnimationDuration()I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {p0, v0, v1, v2}, Lcom/lxj/xpopup/core/BasePopupView;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method protected doDismissAnimation()V
    .locals 1

    .line 401
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->hasShadowBg:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 402
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->shadowBgAnimator:Lcom/lxj/xpopup/animator/ShadowBgAnimator;

    invoke-virtual {v0}, Lcom/lxj/xpopup/animator/ShadowBgAnimator;->animateDismiss()V

    .line 404
    :cond_0
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupContentAnimator:Lcom/lxj/xpopup/animator/PopupAnimator;

    if-eqz v0, :cond_1

    .line 405
    invoke-virtual {v0}, Lcom/lxj/xpopup/animator/PopupAnimator;->animateDismiss()V

    :cond_1
    return-void
.end method

.method protected doShowAnimation()V
    .locals 3

    .line 388
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->hasShadowBg:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 389
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->shadowBgAnimator:Lcom/lxj/xpopup/animator/ShadowBgAnimator;

    iget-object v1, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v1, v1, Lcom/lxj/xpopup/core/PopupInfo;->popupAnimation:Lcom/lxj/xpopup/enums/PopupAnimation;

    sget-object v2, Lcom/lxj/xpopup/enums/PopupAnimation;->NoAnimation:Lcom/lxj/xpopup/enums/PopupAnimation;

    if-ne v1, v2, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    iput-boolean v1, v0, Lcom/lxj/xpopup/animator/ShadowBgAnimator;->isZeroDuration:Z

    .line 390
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->shadowBgAnimator:Lcom/lxj/xpopup/animator/ShadowBgAnimator;

    invoke-virtual {v0}, Lcom/lxj/xpopup/animator/ShadowBgAnimator;->animateShow()V

    .line 392
    :cond_1
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupContentAnimator:Lcom/lxj/xpopup/animator/PopupAnimator;

    if-eqz v0, :cond_2

    .line 393
    invoke-virtual {v0}, Lcom/lxj/xpopup/animator/PopupAnimator;->animateShow()V

    :cond_2
    return-void
.end method

.method public focusAndProcessBackPress()V
    .locals 5

    .line 237
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-boolean v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->isRequestFocus:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 238
    invoke-virtual {p0, v1}, Lcom/lxj/xpopup/core/BasePopupView;->setFocusableInTouchMode(Z)V

    .line 239
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->requestFocus()Z

    .line 240
    sget-object v0, Lcom/lxj/xpopup/core/BasePopupView;->stack:Ljava/util/Stack;

    invoke-virtual {v0, p0}, Ljava/util/Stack;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/lxj/xpopup/core/BasePopupView;->stack:Ljava/util/Stack;

    invoke-virtual {v0, p0}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    .line 243
    :cond_0
    new-instance v0, Lcom/lxj/xpopup/core/BasePopupView$BackPressListener;

    invoke-direct {v0, p0}, Lcom/lxj/xpopup/core/BasePopupView$BackPressListener;-><init>(Lcom/lxj/xpopup/core/BasePopupView;)V

    invoke-virtual {p0, v0}, Lcom/lxj/xpopup/core/BasePopupView;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    .line 244
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-boolean v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->autoFocusEditText:Z

    if-nez v0, :cond_1

    invoke-virtual {p0, p0}, Lcom/lxj/xpopup/core/BasePopupView;->showSoftInput(Landroid/view/View;)V

    .line 247
    :cond_1
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 248
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->getPopupContentView()Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/view/ViewGroup;

    invoke-static {v0, v2}, Lcom/lxj/xpopup/util/XPopupUtils;->findAllEditText(Ljava/util/ArrayList;Landroid/view/ViewGroup;)V

    const/4 v2, 0x0

    .line 249
    :goto_0
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_3

    .line 250
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/widget/EditText;

    .line 251
    new-instance v4, Lcom/lxj/xpopup/core/BasePopupView$BackPressListener;

    invoke-direct {v4, p0}, Lcom/lxj/xpopup/core/BasePopupView$BackPressListener;-><init>(Lcom/lxj/xpopup/core/BasePopupView;)V

    invoke-virtual {v3, v4}, Landroid/widget/EditText;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    if-nez v2, :cond_2

    .line 252
    iget-object v4, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-boolean v4, v4, Lcom/lxj/xpopup/core/PopupInfo;->autoFocusEditText:Z

    if-eqz v4, :cond_2

    .line 253
    invoke-virtual {v3, v1}, Landroid/widget/EditText;->setFocusable(Z)V

    .line 254
    invoke-virtual {v3, v1}, Landroid/widget/EditText;->setFocusableInTouchMode(Z)V

    .line 255
    invoke-virtual {v3}, Landroid/widget/EditText;->requestFocus()Z

    .line 256
    invoke-virtual {p0, v3}, Lcom/lxj/xpopup/core/BasePopupView;->showSoftInput(Landroid/view/View;)V

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    return-void
.end method

.method protected genAnimatorByPopupType()Lcom/lxj/xpopup/animator/PopupAnimator;
    .locals 3

    .line 313
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->popupAnimation:Lcom/lxj/xpopup/enums/PopupAnimation;

    if-nez v0, :cond_0

    goto :goto_0

    .line 314
    :cond_0
    sget-object v0, Lcom/lxj/xpopup/core/BasePopupView$7;->$SwitchMap$com$lxj$xpopup$enums$PopupAnimation:[I

    iget-object v2, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v2, v2, Lcom/lxj/xpopup/core/PopupInfo;->popupAnimation:Lcom/lxj/xpopup/enums/PopupAnimation;

    invoke-virtual {v2}, Lcom/lxj/xpopup/enums/PopupAnimation;->ordinal()I

    move-result v2

    aget v0, v0, v2

    packed-switch v0, :pswitch_data_0

    return-object v1

    .line 345
    :pswitch_0
    new-instance v0, Lcom/lxj/xpopup/animator/EmptyAnimator;

    invoke-direct {v0}, Lcom/lxj/xpopup/animator/EmptyAnimator;-><init>()V

    return-object v0

    .line 342
    :pswitch_1
    new-instance v0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;

    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->getPopupContentView()Landroid/view/View;

    move-result-object v1

    iget-object v2, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v2, v2, Lcom/lxj/xpopup/core/PopupInfo;->popupAnimation:Lcom/lxj/xpopup/enums/PopupAnimation;

    invoke-direct {v0, v1, v2}, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;-><init>(Landroid/view/View;Lcom/lxj/xpopup/enums/PopupAnimation;)V

    return-object v0

    .line 332
    :pswitch_2
    new-instance v0, Lcom/lxj/xpopup/animator/TranslateAnimator;

    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->getPopupContentView()Landroid/view/View;

    move-result-object v1

    iget-object v2, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v2, v2, Lcom/lxj/xpopup/core/PopupInfo;->popupAnimation:Lcom/lxj/xpopup/enums/PopupAnimation;

    invoke-direct {v0, v1, v2}, Lcom/lxj/xpopup/animator/TranslateAnimator;-><init>(Landroid/view/View;Lcom/lxj/xpopup/enums/PopupAnimation;)V

    return-object v0

    .line 326
    :pswitch_3
    new-instance v0, Lcom/lxj/xpopup/animator/TranslateAlphaAnimator;

    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->getPopupContentView()Landroid/view/View;

    move-result-object v1

    iget-object v2, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v2, v2, Lcom/lxj/xpopup/core/PopupInfo;->popupAnimation:Lcom/lxj/xpopup/enums/PopupAnimation;

    invoke-direct {v0, v1, v2}, Lcom/lxj/xpopup/animator/TranslateAlphaAnimator;-><init>(Landroid/view/View;Lcom/lxj/xpopup/enums/PopupAnimation;)V

    return-object v0

    .line 320
    :pswitch_4
    new-instance v0, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;

    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->getPopupContentView()Landroid/view/View;

    move-result-object v1

    iget-object v2, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v2, v2, Lcom/lxj/xpopup/core/PopupInfo;->popupAnimation:Lcom/lxj/xpopup/enums/PopupAnimation;

    invoke-direct {v0, v1, v2}, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;-><init>(Landroid/view/View;Lcom/lxj/xpopup/enums/PopupAnimation;)V

    return-object v0

    :cond_1
    :goto_0
    return-object v1

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public getAnimationDuration()I
    .locals 2

    .line 423
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->popupAnimation:Lcom/lxj/xpopup/enums/PopupAnimation;

    sget-object v1, Lcom/lxj/xpopup/enums/PopupAnimation;->NoAnimation:Lcom/lxj/xpopup/enums/PopupAnimation;

    if-ne v0, v1, :cond_0

    const/16 v0, 0xa

    return v0

    :cond_0
    invoke-static {}, Lcom/lxj/xpopup/XPopup;->getAnimationDuration()I

    move-result v0

    return v0
.end method

.method protected getImplLayoutId()I
    .locals 1

    const/4 v0, -0x1

    return v0
.end method

.method protected getMaxHeight()I
    .locals 1

    .line 441
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->maxHeight:I

    return v0
.end method

.method protected getMaxWidth()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method protected getPopupAnimator()Lcom/lxj/xpopup/animator/PopupAnimator;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getPopupContentView()Landroid/view/View;
    .locals 1

    const/4 v0, 0x0

    .line 415
    invoke-virtual {p0, v0}, Lcom/lxj/xpopup/core/BasePopupView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

.method protected getPopupHeight()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getPopupImplView()Landroid/view/View;
    .locals 2

    .line 419
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->getPopupContentView()Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

.method protected abstract getPopupLayoutId()I
.end method

.method protected getPopupWidth()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method protected getTargetSizeView()Landroid/view/View;
    .locals 1

    .line 463
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->getPopupContentView()Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

.method protected init()V
    .locals 4

    .line 76
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupStatus:Lcom/lxj/xpopup/enums/PopupStatus;

    sget-object v1, Lcom/lxj/xpopup/enums/PopupStatus;->Showing:Lcom/lxj/xpopup/enums/PopupStatus;

    if-ne v0, v1, :cond_0

    return-void

    .line 77
    :cond_0
    sget-object v0, Lcom/lxj/xpopup/enums/PopupStatus;->Showing:Lcom/lxj/xpopup/enums/PopupStatus;

    iput-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupStatus:Lcom/lxj/xpopup/enums/PopupStatus;

    .line 78
    invoke-static {}, Lcom/lxj/xpopup/util/navbar/NavigationBarObserver;->getInstance()Lcom/lxj/xpopup/util/navbar/NavigationBarObserver;

    move-result-object v0

    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/lxj/xpopup/util/navbar/NavigationBarObserver;->register(Landroid/content/Context;)V

    .line 79
    invoke-static {}, Lcom/lxj/xpopup/util/navbar/NavigationBarObserver;->getInstance()Lcom/lxj/xpopup/util/navbar/NavigationBarObserver;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/lxj/xpopup/util/navbar/NavigationBarObserver;->addOnNavigationBarListener(Lcom/lxj/xpopup/util/navbar/OnNavigationBarListener;)V

    .line 82
    iget-boolean v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->isCreated:Z

    if-nez v0, :cond_1

    .line 83
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->initPopupContent()V

    .line 86
    :cond_1
    instance-of v0, p0, Lcom/lxj/xpopup/impl/FullScreenPopupView;

    if-nez v0, :cond_4

    instance-of v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;

    if-nez v0, :cond_4

    .line 87
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->getTargetSizeView()Landroid/view/View;

    move-result-object v0

    .line 88
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->getMaxWidth()I

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->getPopupWidth()I

    move-result v1

    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->getMaxWidth()I

    move-result v2

    if-le v1, v2, :cond_2

    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->getMaxWidth()I

    move-result v1

    goto :goto_0

    :cond_2
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->getPopupWidth()I

    move-result v1

    .line 89
    :goto_0
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->getMaxHeight()I

    move-result v2

    if-eqz v2, :cond_3

    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->getPopupHeight()I

    move-result v2

    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->getMaxHeight()I

    move-result v3

    if-le v2, v3, :cond_3

    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->getMaxHeight()I

    move-result v2

    goto :goto_1

    :cond_3
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->getPopupHeight()I

    move-result v2

    .line 87
    :goto_1
    invoke-static {v0, v1, v2}, Lcom/lxj/xpopup/util/XPopupUtils;->setWidthHeight(Landroid/view/View;II)V

    .line 92
    :cond_4
    iget-boolean v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->isCreated:Z

    if-nez v0, :cond_5

    const/4 v0, 0x1

    .line 93
    iput-boolean v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->isCreated:Z

    .line 94
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->onCreate()V

    .line 95
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->xPopupCallback:Lcom/lxj/xpopup/interfaces/XPopupCallback;

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->xPopupCallback:Lcom/lxj/xpopup/interfaces/XPopupCallback;

    invoke-interface {v0}, Lcom/lxj/xpopup/interfaces/XPopupCallback;->onCreated()V

    .line 97
    :cond_5
    new-instance v0, Lcom/lxj/xpopup/core/BasePopupView$1;

    invoke-direct {v0, p0}, Lcom/lxj/xpopup/core/BasePopupView$1;-><init>(Lcom/lxj/xpopup/core/BasePopupView;)V

    const-wide/16 v1, 0x32

    invoke-virtual {p0, v0, v1, v2}, Lcom/lxj/xpopup/core/BasePopupView;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method protected initPopupContent()V
    .locals 0

    return-void
.end method

.method public isDismiss()Z
    .locals 2

    .line 545
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupStatus:Lcom/lxj/xpopup/enums/PopupStatus;

    sget-object v1, Lcom/lxj/xpopup/enums/PopupStatus;->Dismiss:Lcom/lxj/xpopup/enums/PopupStatus;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public isShow()Z
    .locals 2

    .line 541
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupStatus:Lcom/lxj/xpopup/enums/PopupStatus;

    sget-object v1, Lcom/lxj/xpopup/enums/PopupStatus;->Dismiss:Lcom/lxj/xpopup/enums/PopupStatus;

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method protected onCreate()V
    .locals 0

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .line 570
    invoke-super {p0}, Landroid/widget/FrameLayout;->onDetachedFromWindow()V

    .line 571
    sget-object v0, Lcom/lxj/xpopup/core/BasePopupView;->stack:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->clear()V

    .line 572
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->doAfterShowTask:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/lxj/xpopup/core/BasePopupView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 573
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->doAfterDismissTask:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/lxj/xpopup/core/BasePopupView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 574
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->decorView:Landroid/view/ViewGroup;

    invoke-static {v0, p0}, Lcom/lxj/xpopup/util/KeyboardUtils;->removeLayoutChangeListener(Landroid/view/View;Lcom/lxj/xpopup/core/BasePopupView;)V

    .line 575
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->showSoftInputTask:Lcom/lxj/xpopup/core/BasePopupView$ShowSoftInputTask;

    if-eqz v0, :cond_0

    invoke-virtual {p0, v0}, Lcom/lxj/xpopup/core/BasePopupView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 576
    :cond_0
    sget-object v0, Lcom/lxj/xpopup/enums/PopupStatus;->Dismiss:Lcom/lxj/xpopup/enums/PopupStatus;

    iput-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupStatus:Lcom/lxj/xpopup/enums/PopupStatus;

    const/4 v0, 0x0

    .line 577
    iput-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->showSoftInputTask:Lcom/lxj/xpopup/core/BasePopupView$ShowSoftInputTask;

    const/4 v0, 0x0

    .line 578
    iput-boolean v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->hasMoveUp:Z

    return-void
.end method

.method protected onDismiss()V
    .locals 0

    return-void
.end method

.method public onNavigationBarChange(Z)V
    .locals 0

    if-nez p1, :cond_0

    .line 148
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->applyFull()V

    return-void

    :cond_0
    const/4 p1, 0x1

    .line 150
    invoke-virtual {p0, p1}, Lcom/lxj/xpopup/core/BasePopupView;->applySize(Z)V

    return-void
.end method

.method protected onShow()V
    .locals 0

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 8

    .line 586
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 587
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->getPopupContentView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    .line 588
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    invoke-static {v1, v2, v0}, Lcom/lxj/xpopup/util/XPopupUtils;->isInRect(FFLandroid/graphics/Rect;)Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_3

    .line 589
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-eqz v0, :cond_2

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 595
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v2, p0, Lcom/lxj/xpopup/core/BasePopupView;->x:F

    sub-float/2addr v0, v2

    .line 596
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iget v2, p0, Lcom/lxj/xpopup/core/BasePopupView;->y:F

    sub-float/2addr p1, v2

    float-to-double v2, v0

    const-wide/high16 v4, 0x4000000000000000L    # 2.0

    .line 597
    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v2

    float-to-double v6, p1

    invoke-static {v6, v7, v4, v5}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v4

    add-double/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    double-to-float p1, v2

    .line 598
    iget v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->touchSlop:I

    int-to-float v0, v0

    cmpg-float p1, p1, v0

    if-gez p1, :cond_1

    iget-object p1, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object p1, p1, Lcom/lxj/xpopup/core/PopupInfo;->isDismissOnTouchOutside:Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 599
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->dismiss()V

    :cond_1
    const/4 p1, 0x0

    .line 601
    iput p1, p0, Lcom/lxj/xpopup/core/BasePopupView;->x:F

    .line 602
    iput p1, p0, Lcom/lxj/xpopup/core/BasePopupView;->y:F

    goto :goto_0

    .line 591
    :cond_2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->x:F

    .line 592
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, p0, Lcom/lxj/xpopup/core/BasePopupView;->y:F

    :cond_3
    :goto_0
    return v1
.end method

.method public show()Lcom/lxj/xpopup/core/BasePopupView;
    .locals 3

    .line 182
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object p0

    .line 183
    :cond_0
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    .line 184
    iget-object v1, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/view/ViewGroup;

    iput-object v2, v1, Lcom/lxj/xpopup/core/PopupInfo;->decorView:Landroid/view/ViewGroup;

    .line 185
    new-instance v1, Lcom/lxj/xpopup/core/BasePopupView$2;

    invoke-direct {v1, p0}, Lcom/lxj/xpopup/core/BasePopupView$2;-><init>(Lcom/lxj/xpopup/core/BasePopupView;)V

    invoke-static {v0, p0, v1}, Lcom/lxj/xpopup/util/KeyboardUtils;->registerSoftInputChangedListener(Landroid/app/Activity;Lcom/lxj/xpopup/core/BasePopupView;Lcom/lxj/xpopup/util/KeyboardUtils$OnSoftInputChangedListener;)V

    .line 199
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->decorView:Landroid/view/ViewGroup;

    new-instance v1, Lcom/lxj/xpopup/core/BasePopupView$3;

    invoke-direct {v1, p0}, Lcom/lxj/xpopup/core/BasePopupView$3;-><init>(Lcom/lxj/xpopup/core/BasePopupView;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->post(Ljava/lang/Runnable;)Z

    return-object p0
.end method

.method protected showSoftInput(Landroid/view/View;)V
    .locals 2

    .line 262
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->autoOpenSoftInput:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 263
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->showSoftInputTask:Lcom/lxj/xpopup/core/BasePopupView$ShowSoftInputTask;

    if-nez v0, :cond_0

    .line 264
    new-instance v0, Lcom/lxj/xpopup/core/BasePopupView$ShowSoftInputTask;

    invoke-direct {v0, p0, p1}, Lcom/lxj/xpopup/core/BasePopupView$ShowSoftInputTask;-><init>(Lcom/lxj/xpopup/core/BasePopupView;Landroid/view/View;)V

    iput-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView;->showSoftInputTask:Lcom/lxj/xpopup/core/BasePopupView$ShowSoftInputTask;

    goto :goto_0

    .line 266
    :cond_0
    invoke-virtual {p0, v0}, Lcom/lxj/xpopup/core/BasePopupView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 268
    :goto_0
    iget-object p1, p0, Lcom/lxj/xpopup/core/BasePopupView;->showSoftInputTask:Lcom/lxj/xpopup/core/BasePopupView$ShowSoftInputTask;

    const-wide/16 v0, 0xa

    invoke-virtual {p0, p1, v0, v1}, Lcom/lxj/xpopup/core/BasePopupView;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_1
    return-void
.end method

.method public toggle()V
    .locals 1

    .line 549
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->isShow()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 550
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->dismiss()V

    return-void

    .line 552
    :cond_0
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/BasePopupView;->show()Lcom/lxj/xpopup/core/BasePopupView;

    return-void
.end method
