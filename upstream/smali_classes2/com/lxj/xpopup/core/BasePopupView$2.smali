.class Lcom/lxj/xpopup/core/BasePopupView$2;
.super Ljava/lang/Object;
.source "BasePopupView.java"

# interfaces
.implements Lcom/lxj/xpopup/util/KeyboardUtils$OnSoftInputChangedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lxj/xpopup/core/BasePopupView;->show()Lcom/lxj/xpopup/core/BasePopupView;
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

    .line 185
    iput-object p1, p0, Lcom/lxj/xpopup/core/BasePopupView$2;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSoftInputChanged(I)V
    .locals 1

    if-nez p1, :cond_0

    .line 189
    iget-object p1, p0, Lcom/lxj/xpopup/core/BasePopupView$2;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    invoke-static {p1}, Lcom/lxj/xpopup/util/XPopupUtils;->moveDown(Lcom/lxj/xpopup/core/BasePopupView;)V

    .line 190
    iget-object p1, p0, Lcom/lxj/xpopup/core/BasePopupView$2;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/lxj/xpopup/core/BasePopupView;->access$102(Lcom/lxj/xpopup/core/BasePopupView;Z)Z

    return-void

    .line 193
    :cond_0
    iget-object v0, p0, Lcom/lxj/xpopup/core/BasePopupView$2;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    invoke-static {p1, v0}, Lcom/lxj/xpopup/util/XPopupUtils;->moveUpToKeyboard(ILcom/lxj/xpopup/core/BasePopupView;)V

    .line 194
    iget-object p1, p0, Lcom/lxj/xpopup/core/BasePopupView$2;->this$0:Lcom/lxj/xpopup/core/BasePopupView;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/lxj/xpopup/core/BasePopupView;->access$102(Lcom/lxj/xpopup/core/BasePopupView;Z)Z

    return-void
.end method
