.class Lcom/lxj/xpopup/core/BasePopupView$ShowSoftInputTask;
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
    name = "ShowSoftInputTask"
.end annotation


# instance fields
.field focusView:Landroid/view/View;

.field isDone:Z

.field final synthetic this$0:Lcom/lxj/xpopup/core/BasePopupView;


# direct methods
.method public constructor <init>(Lcom/lxj/xpopup/core/BasePopupView;Landroid/view/View;)V
    .locals 0

    .line 283
    iput-object p1, p0, Lcom/lxj/xpopup/core/BasePopupView$ShowSoftInputTask;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 281
    iput-boolean p1, p0, Lcom/lxj/xpopup/core/BasePopupView$ShowSoftInputTask;->isDone:Z

    .line 284
    iput-object p2, p0, Lcom/lxj/xpopup/core/BasePopupView$ShowSoftInputTask;->focusView:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 289
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$ShowSoftInputTask;->focusView:Landroid/view/View;

    if-eqz v0, :cond_0

    iget-boolean v1, p0, Lcom/lxj/xpopup/core/BasePopupView$ShowSoftInputTask;->isDone:Z

    if-nez v1, :cond_0

    const/4 v1, 0x1

    .line 290
    iput-boolean v1, p0, Lcom/lxj/xpopup/core/BasePopupView$ShowSoftInputTask;->isDone:Z

    .line 291
    invoke-static {v0}, Lcom/lxj/xpopup/util/KeyboardUtils;->showSoftInput(Landroid/view/View;)V

    :cond_0
    return-void
.end method
