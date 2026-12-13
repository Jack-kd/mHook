.class Lcom/lxj/xpopup/core/DrawerPopupView$1;
.super Ljava/lang/Object;
.source "DrawerPopupView.java"

# interfaces
.implements Lcom/lxj/xpopup/widget/PopupDrawerLayout$OnCloseListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lxj/xpopup/core/DrawerPopupView;->initPopupContent()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lxj/xpopup/core/DrawerPopupView;


# direct methods
.method constructor <init>(Lcom/lxj/xpopup/core/DrawerPopupView;)V
    .locals 0

    .line 38
    iput-object p1, p0, Lcom/lxj/xpopup/core/DrawerPopupView$1;->this$0:Lcom/lxj/xpopup/core/DrawerPopupView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClose()V
    .locals 1

    .line 41
    iget-object v0, p0, Lcom/lxj/xpopup/core/DrawerPopupView$1;->this$0:Lcom/lxj/xpopup/core/DrawerPopupView;

    invoke-static {v0}, Lcom/lxj/xpopup/core/DrawerPopupView;->access$001(Lcom/lxj/xpopup/core/DrawerPopupView;)V

    return-void
.end method

.method public onDismissing(F)V
    .locals 1

    .line 51
    iget-object p1, p0, Lcom/lxj/xpopup/core/DrawerPopupView$1;->this$0:Lcom/lxj/xpopup/core/DrawerPopupView;

    iget-object p1, p1, Lcom/lxj/xpopup/core/DrawerPopupView;->drawerLayout:Lcom/lxj/xpopup/widget/PopupDrawerLayout;

    iget-object v0, p0, Lcom/lxj/xpopup/core/DrawerPopupView$1;->this$0:Lcom/lxj/xpopup/core/DrawerPopupView;

    iget-object v0, v0, Lcom/lxj/xpopup/core/DrawerPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->hasStatusBarShadow:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    iput-boolean v0, p1, Lcom/lxj/xpopup/widget/PopupDrawerLayout;->isDrawStatusBarShadow:Z

    return-void
.end method

.method public onOpen()V
    .locals 1

    .line 46
    iget-object v0, p0, Lcom/lxj/xpopup/core/DrawerPopupView$1;->this$0:Lcom/lxj/xpopup/core/DrawerPopupView;

    invoke-static {v0}, Lcom/lxj/xpopup/core/DrawerPopupView;->access$101(Lcom/lxj/xpopup/core/DrawerPopupView;)V

    return-void
.end method
