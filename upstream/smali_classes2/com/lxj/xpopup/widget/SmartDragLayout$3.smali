.class Lcom/lxj/xpopup/widget/SmartDragLayout$3;
.super Ljava/lang/Object;
.source "SmartDragLayout.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lxj/xpopup/widget/SmartDragLayout;->smoothScroll(IZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lxj/xpopup/widget/SmartDragLayout;

.field final synthetic val$dy:I

.field final synthetic val$isOpen:Z


# direct methods
.method constructor <init>(Lcom/lxj/xpopup/widget/SmartDragLayout;IZ)V
    .locals 0

    .line 213
    iput-object p1, p0, Lcom/lxj/xpopup/widget/SmartDragLayout$3;->this$0:Lcom/lxj/xpopup/widget/SmartDragLayout;

    iput p2, p0, Lcom/lxj/xpopup/widget/SmartDragLayout$3;->val$dy:I

    iput-boolean p3, p0, Lcom/lxj/xpopup/widget/SmartDragLayout$3;->val$isOpen:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 216
    iget-object v0, p0, Lcom/lxj/xpopup/widget/SmartDragLayout$3;->this$0:Lcom/lxj/xpopup/widget/SmartDragLayout;

    iget-object v1, v0, Lcom/lxj/xpopup/widget/SmartDragLayout;->scroller:Landroid/widget/OverScroller;

    iget-object v0, p0, Lcom/lxj/xpopup/widget/SmartDragLayout$3;->this$0:Lcom/lxj/xpopup/widget/SmartDragLayout;

    invoke-virtual {v0}, Lcom/lxj/xpopup/widget/SmartDragLayout;->getScrollX()I

    move-result v2

    iget-object v0, p0, Lcom/lxj/xpopup/widget/SmartDragLayout$3;->this$0:Lcom/lxj/xpopup/widget/SmartDragLayout;

    invoke-virtual {v0}, Lcom/lxj/xpopup/widget/SmartDragLayout;->getScrollY()I

    move-result v3

    iget v5, p0, Lcom/lxj/xpopup/widget/SmartDragLayout$3;->val$dy:I

    iget-boolean v0, p0, Lcom/lxj/xpopup/widget/SmartDragLayout$3;->val$isOpen:Z

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/lxj/xpopup/XPopup;->getAnimationDuration()I

    move-result v0

    int-to-float v0, v0

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/lxj/xpopup/XPopup;->getAnimationDuration()I

    move-result v0

    int-to-float v0, v0

    const v4, 0x3f4ccccd    # 0.8f

    mul-float/2addr v0, v4

    :goto_0
    float-to-int v6, v0

    const/4 v4, 0x0

    invoke-virtual/range {v1 .. v6}, Landroid/widget/OverScroller;->startScroll(IIIII)V

    .line 217
    iget-object v0, p0, Lcom/lxj/xpopup/widget/SmartDragLayout$3;->this$0:Lcom/lxj/xpopup/widget/SmartDragLayout;

    invoke-static {v0}, Landroidx/core/view/ViewCompat;->postInvalidateOnAnimation(Landroid/view/View;)V

    return-void
.end method
