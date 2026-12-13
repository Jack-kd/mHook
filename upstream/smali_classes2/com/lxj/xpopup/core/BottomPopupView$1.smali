.class Lcom/lxj/xpopup/core/BottomPopupView$1;
.super Ljava/lang/Object;
.source "BottomPopupView.java"

# interfaces
.implements Lcom/lxj/xpopup/widget/SmartDragLayout$OnCloseListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lxj/xpopup/core/BottomPopupView;->initPopupContent()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lxj/xpopup/core/BottomPopupView;


# direct methods
.method constructor <init>(Lcom/lxj/xpopup/core/BottomPopupView;)V
    .locals 0

    .line 45
    iput-object p1, p0, Lcom/lxj/xpopup/core/BottomPopupView$1;->this$0:Lcom/lxj/xpopup/core/BottomPopupView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClose()V
    .locals 1

    .line 48
    iget-object v0, p0, Lcom/lxj/xpopup/core/BottomPopupView$1;->this$0:Lcom/lxj/xpopup/core/BottomPopupView;

    invoke-virtual {v0}, Lcom/lxj/xpopup/core/BottomPopupView;->doAfterDismiss()V

    return-void
.end method

.method public onOpen()V
    .locals 1

    .line 52
    iget-object v0, p0, Lcom/lxj/xpopup/core/BottomPopupView$1;->this$0:Lcom/lxj/xpopup/core/BottomPopupView;

    invoke-static {v0}, Lcom/lxj/xpopup/core/BottomPopupView;->access$001(Lcom/lxj/xpopup/core/BottomPopupView;)V

    return-void
.end method
