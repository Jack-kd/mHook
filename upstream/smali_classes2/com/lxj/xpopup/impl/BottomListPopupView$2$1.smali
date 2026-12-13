.class Lcom/lxj/xpopup/impl/BottomListPopupView$2$1;
.super Ljava/lang/Object;
.source "BottomListPopupView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lxj/xpopup/impl/BottomListPopupView$2;->onItemClick(Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/lxj/xpopup/impl/BottomListPopupView$2;


# direct methods
.method constructor <init>(Lcom/lxj/xpopup/impl/BottomListPopupView$2;)V
    .locals 0

    .line 115
    iput-object p1, p0, Lcom/lxj/xpopup/impl/BottomListPopupView$2$1;->this$1:Lcom/lxj/xpopup/impl/BottomListPopupView$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 118
    iget-object v0, p0, Lcom/lxj/xpopup/impl/BottomListPopupView$2$1;->this$1:Lcom/lxj/xpopup/impl/BottomListPopupView$2;

    iget-object v0, v0, Lcom/lxj/xpopup/impl/BottomListPopupView$2;->this$0:Lcom/lxj/xpopup/impl/BottomListPopupView;

    iget-object v0, v0, Lcom/lxj/xpopup/impl/BottomListPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->autoDismiss:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/lxj/xpopup/impl/BottomListPopupView$2$1;->this$1:Lcom/lxj/xpopup/impl/BottomListPopupView$2;

    iget-object v0, v0, Lcom/lxj/xpopup/impl/BottomListPopupView$2;->this$0:Lcom/lxj/xpopup/impl/BottomListPopupView;

    invoke-virtual {v0}, Lcom/lxj/xpopup/impl/BottomListPopupView;->dismiss()V

    :cond_0
    return-void
.end method
