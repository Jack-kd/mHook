.class Lcom/lxj/xpopup/core/BasePopupView$6;
.super Ljava/lang/Object;
.source "BasePopupView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lxj/xpopup/core/BasePopupView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lxj/xpopup/core/BasePopupView;


# direct methods
.method constructor <init>(Lcom/lxj/xpopup/core/BasePopupView;)V
    .locals 0

    .line 499
    iput-object p1, p0, Lcom/lxj/xpopup/core/BasePopupView$6;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 502
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$6;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    invoke-virtual {v0}, Lcom/lxj/xpopup/core/BasePopupView;->onDismiss()V

    .line 503
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$6;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    iget-object v0, v0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$6;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    iget-object v0, v0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->xPopupCallback:Lcom/lxj/xpopup/interfaces/XPopupCallback;

    if-eqz v0, :cond_0

    .line 504
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$6;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    iget-object v0, v0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->xPopupCallback:Lcom/lxj/xpopup/interfaces/XPopupCallback;

    invoke-interface {v0}, Lcom/lxj/xpopup/interfaces/XPopupCallback;->onDismiss()V

    .line 506
    :cond_0
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$6;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    iget-object v0, v0, Lcom/lxj/xpopup/core/BasePopupView;->dismissWithRunnable:Ljava/lang/Runnable;

    if-eqz v0, :cond_1

    .line 507
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$6;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    iget-object v0, v0, Lcom/lxj/xpopup/core/BasePopupView;->dismissWithRunnable:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 508
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$6;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    const/4 v1, 0x0

    iput-object v1, v0, Lcom/lxj/xpopup/core/BasePopupView;->dismissWithRunnable:Ljava/lang/Runnable;

    .line 510
    :cond_1
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$6;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    sget-object v1, Lcom/lxj/xpopup/enums/PopupStatus;->Dismiss:Lcom/lxj/xpopup/enums/PopupStatus;

    iput-object v1, v0, Lcom/lxj/xpopup/core/BasePopupView;->popupStatus:Lcom/lxj/xpopup/enums/PopupStatus;

    .line 511
    invoke-static {}, Lcom/lxj/xpopup/util/navbar/NavigationBarObserver;->getInstance()Lcom/lxj/xpopup/util/navbar/NavigationBarObserver;

    move-result-object v0

    iget-object v1, p0, Lcom/lxj/xpopup/core/BasePopupView$6;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    invoke-virtual {v0, v1}, Lcom/lxj/xpopup/util/navbar/NavigationBarObserver;->removeOnNavigationBarListener(Lcom/lxj/xpopup/util/navbar/OnNavigationBarListener;)V

    .line 513
    invoke-static {}, Lcom/lxj/xpopup/core/BasePopupView;->access$200()Ljava/util/Stack;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Stack;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-static {}, Lcom/lxj/xpopup/core/BasePopupView;->access$200()Ljava/util/Stack;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    .line 514
    :cond_2
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$6;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    iget-object v0, v0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$6;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    iget-object v0, v0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-boolean v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->isRequestFocus:Z

    if-eqz v0, :cond_4

    .line 515
    invoke-static {}, Lcom/lxj/xpopup/core/BasePopupView;->access$200()Ljava/util/Stack;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Stack;->isEmpty()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_3

    .line 516
    invoke-static {}, Lcom/lxj/xpopup/core/BasePopupView;->access$200()Ljava/util/Stack;

    move-result-object v0

    invoke-static {}, Lcom/lxj/xpopup/core/BasePopupView;->access$200()Ljava/util/Stack;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/Stack;->size()I

    move-result v2

    sub-int/2addr v2, v1

    invoke-virtual {v0, v2}, Ljava/util/Stack;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/lxj/xpopup/core/BasePopupView;

    invoke-virtual {v0}, Lcom/lxj/xpopup/core/BasePopupView;->focusAndProcessBackPress()V

    goto :goto_0

    .line 519
    :cond_3
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$6;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    invoke-virtual {v0}, Lcom/lxj/xpopup/core/BasePopupView;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    const v2, 0x1020002

    invoke-virtual {v0, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 520
    invoke-virtual {v0, v1}, Landroid/view/View;->setFocusable(Z)V

    .line 521
    invoke-virtual {v0, v1}, Landroid/view/View;->setFocusableInTouchMode(Z)V

    .line 526
    :cond_4
    :goto_0
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$6;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    iget-object v0, v0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->decorView:Landroid/view/ViewGroup;

    if-eqz v0, :cond_5

    .line 527
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$6;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    iget-object v0, v0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->decorView:Landroid/view/ViewGroup;

    iget-object v1, p0, Lcom/lxj/xpopup/core/BasePopupView$6;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 528
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$6;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    iget-object v0, v0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->decorView:Landroid/view/ViewGroup;

    iget-object v1, p0, Lcom/lxj/xpopup/core/BasePopupView$6;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    invoke-static {v0, v1}, Lcom/lxj/xpopup/util/KeyboardUtils;->removeLayoutChangeListener(Landroid/view/View;Lcom/lxj/xpopup/core/BasePopupView;)V

    :cond_5
    return-void
.end method
