.class Lcom/lxj/xpopup/core/PositionPopupView$1;
.super Ljava/lang/Object;
.source "PositionPopupView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lxj/xpopup/core/PositionPopupView;->initPopupContent()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lxj/xpopup/core/PositionPopupView;


# direct methods
.method constructor <init>(Lcom/lxj/xpopup/core/PositionPopupView;)V
    .locals 0

    .line 41
    iput-object p1, p0, Lcom/lxj/xpopup/core/PositionPopupView$1;->this$0:Lcom/lxj/xpopup/core/PositionPopupView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 44
    iget-object v0, p0, Lcom/lxj/xpopup/core/PositionPopupView$1;->this$0:Lcom/lxj/xpopup/core/PositionPopupView;

    iget-object v0, v0, Lcom/lxj/xpopup/core/PositionPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-boolean v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->isCenterHorizontal:Z

    if-eqz v0, :cond_0

    .line 45
    iget-object v0, p0, Lcom/lxj/xpopup/core/PositionPopupView$1;->this$0:Lcom/lxj/xpopup/core/PositionPopupView;

    invoke-virtual {v0}, Lcom/lxj/xpopup/core/PositionPopupView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/lxj/xpopup/util/XPopupUtils;->getWindowWidth(Landroid/content/Context;)I

    move-result v0

    iget-object v1, p0, Lcom/lxj/xpopup/core/PositionPopupView$1;->this$0:Lcom/lxj/xpopup/core/PositionPopupView;

    iget-object v1, v1, Lcom/lxj/xpopup/core/PositionPopupView;->attachPopupContainer:Lcom/lxj/xpopup/widget/PartShadowContainer;

    invoke-virtual {v1}, Lcom/lxj/xpopup/widget/PartShadowContainer;->getMeasuredWidth()I

    move-result v1

    sub-int/2addr v0, v1

    int-to-float v0, v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    .line 46
    iget-object v1, p0, Lcom/lxj/xpopup/core/PositionPopupView$1;->this$0:Lcom/lxj/xpopup/core/PositionPopupView;

    iget-object v1, v1, Lcom/lxj/xpopup/core/PositionPopupView;->attachPopupContainer:Lcom/lxj/xpopup/widget/PartShadowContainer;

    invoke-virtual {v1, v0}, Lcom/lxj/xpopup/widget/PartShadowContainer;->setTranslationX(F)V

    goto :goto_0

    .line 48
    :cond_0
    iget-object v0, p0, Lcom/lxj/xpopup/core/PositionPopupView$1;->this$0:Lcom/lxj/xpopup/core/PositionPopupView;

    iget-object v0, v0, Lcom/lxj/xpopup/core/PositionPopupView;->attachPopupContainer:Lcom/lxj/xpopup/widget/PartShadowContainer;

    iget-object v1, p0, Lcom/lxj/xpopup/core/PositionPopupView$1;->this$0:Lcom/lxj/xpopup/core/PositionPopupView;

    iget-object v1, v1, Lcom/lxj/xpopup/core/PositionPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget v1, v1, Lcom/lxj/xpopup/core/PopupInfo;->offsetX:I

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Lcom/lxj/xpopup/widget/PartShadowContainer;->setTranslationX(F)V

    .line 50
    :goto_0
    iget-object v0, p0, Lcom/lxj/xpopup/core/PositionPopupView$1;->this$0:Lcom/lxj/xpopup/core/PositionPopupView;

    iget-object v0, v0, Lcom/lxj/xpopup/core/PositionPopupView;->attachPopupContainer:Lcom/lxj/xpopup/widget/PartShadowContainer;

    iget-object v1, p0, Lcom/lxj/xpopup/core/PositionPopupView$1;->this$0:Lcom/lxj/xpopup/core/PositionPopupView;

    iget-object v1, v1, Lcom/lxj/xpopup/core/PositionPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget v1, v1, Lcom/lxj/xpopup/core/PopupInfo;->offsetY:I

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Lcom/lxj/xpopup/widget/PartShadowContainer;->setTranslationY(F)V

    return-void
.end method
