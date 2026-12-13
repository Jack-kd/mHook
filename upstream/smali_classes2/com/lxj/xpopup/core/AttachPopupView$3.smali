.class Lcom/lxj/xpopup/core/AttachPopupView$3;
.super Ljava/lang/Object;
.source "AttachPopupView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lxj/xpopup/core/AttachPopupView;->doAttach()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lxj/xpopup/core/AttachPopupView;

.field final synthetic val$rect:Landroid/graphics/Rect;


# direct methods
.method constructor <init>(Lcom/lxj/xpopup/core/AttachPopupView;Landroid/graphics/Rect;)V
    .locals 0

    .line 188
    iput-object p1, p0, Lcom/lxj/xpopup/core/AttachPopupView$3;->this$0:Lcom/lxj/xpopup/core/AttachPopupView;

    iput-object p2, p0, Lcom/lxj/xpopup/core/AttachPopupView$3;->val$rect:Landroid/graphics/Rect;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 191
    iget-object v0, p0, Lcom/lxj/xpopup/core/AttachPopupView$3;->this$0:Lcom/lxj/xpopup/core/AttachPopupView;

    iget-boolean v1, v0, Lcom/lxj/xpopup/core/AttachPopupView;->isShowLeft:Z

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/lxj/xpopup/core/AttachPopupView$3;->val$rect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->left:I

    int-to-float v1, v1

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/lxj/xpopup/core/AttachPopupView$3;->this$0:Lcom/lxj/xpopup/core/AttachPopupView;

    iget v1, v1, Lcom/lxj/xpopup/core/AttachPopupView;->maxX:F

    :goto_0
    iget-object v2, p0, Lcom/lxj/xpopup/core/AttachPopupView$3;->this$0:Lcom/lxj/xpopup/core/AttachPopupView;

    iget-boolean v2, v2, Lcom/lxj/xpopup/core/AttachPopupView;->isShowLeft:Z

    if-eqz v2, :cond_1

    iget-object v2, p0, Lcom/lxj/xpopup/core/AttachPopupView$3;->this$0:Lcom/lxj/xpopup/core/AttachPopupView;

    iget v2, v2, Lcom/lxj/xpopup/core/AttachPopupView;->defaultOffsetX:I

    goto :goto_1

    :cond_1
    iget-object v2, p0, Lcom/lxj/xpopup/core/AttachPopupView$3;->this$0:Lcom/lxj/xpopup/core/AttachPopupView;

    iget v2, v2, Lcom/lxj/xpopup/core/AttachPopupView;->defaultOffsetX:I

    neg-int v2, v2

    :goto_1
    int-to-float v2, v2

    add-float/2addr v1, v2

    iput v1, v0, Lcom/lxj/xpopup/core/AttachPopupView;->translationX:F

    .line 192
    iget-object v0, p0, Lcom/lxj/xpopup/core/AttachPopupView$3;->this$0:Lcom/lxj/xpopup/core/AttachPopupView;

    iget-object v0, v0, Lcom/lxj/xpopup/core/AttachPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-boolean v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->isCenterHorizontal:Z

    if-eqz v0, :cond_3

    .line 194
    iget-object v0, p0, Lcom/lxj/xpopup/core/AttachPopupView$3;->this$0:Lcom/lxj/xpopup/core/AttachPopupView;

    iget-boolean v0, v0, Lcom/lxj/xpopup/core/AttachPopupView;->isShowLeft:Z

    const/high16 v1, 0x40000000    # 2.0f

    if-eqz v0, :cond_2

    .line 195
    iget-object v0, p0, Lcom/lxj/xpopup/core/AttachPopupView$3;->this$0:Lcom/lxj/xpopup/core/AttachPopupView;

    iget v2, v0, Lcom/lxj/xpopup/core/AttachPopupView;->translationX:F

    iget-object v3, p0, Lcom/lxj/xpopup/core/AttachPopupView$3;->val$rect:Landroid/graphics/Rect;

    invoke-virtual {v3}, Landroid/graphics/Rect;->width()I

    move-result v3

    iget-object v4, p0, Lcom/lxj/xpopup/core/AttachPopupView$3;->this$0:Lcom/lxj/xpopup/core/AttachPopupView;

    invoke-virtual {v4}, Lcom/lxj/xpopup/core/AttachPopupView;->getPopupContentView()Landroid/view/View;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/View;->getMeasuredWidth()I

    move-result v4

    sub-int/2addr v3, v4

    int-to-float v3, v3

    div-float/2addr v3, v1

    add-float/2addr v2, v3

    iput v2, v0, Lcom/lxj/xpopup/core/AttachPopupView;->translationX:F

    goto :goto_2

    .line 197
    :cond_2
    iget-object v0, p0, Lcom/lxj/xpopup/core/AttachPopupView$3;->this$0:Lcom/lxj/xpopup/core/AttachPopupView;

    iget v2, v0, Lcom/lxj/xpopup/core/AttachPopupView;->translationX:F

    iget-object v3, p0, Lcom/lxj/xpopup/core/AttachPopupView$3;->val$rect:Landroid/graphics/Rect;

    invoke-virtual {v3}, Landroid/graphics/Rect;->width()I

    move-result v3

    iget-object v4, p0, Lcom/lxj/xpopup/core/AttachPopupView$3;->this$0:Lcom/lxj/xpopup/core/AttachPopupView;

    invoke-virtual {v4}, Lcom/lxj/xpopup/core/AttachPopupView;->getPopupContentView()Landroid/view/View;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/View;->getMeasuredWidth()I

    move-result v4

    sub-int/2addr v3, v4

    int-to-float v3, v3

    div-float/2addr v3, v1

    sub-float/2addr v2, v3

    iput v2, v0, Lcom/lxj/xpopup/core/AttachPopupView;->translationX:F

    .line 199
    :cond_3
    :goto_2
    iget-object v0, p0, Lcom/lxj/xpopup/core/AttachPopupView$3;->this$0:Lcom/lxj/xpopup/core/AttachPopupView;

    invoke-virtual {v0}, Lcom/lxj/xpopup/core/AttachPopupView;->isShowUpToTarget()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 202
    iget-object v0, p0, Lcom/lxj/xpopup/core/AttachPopupView$3;->this$0:Lcom/lxj/xpopup/core/AttachPopupView;

    iget-object v1, p0, Lcom/lxj/xpopup/core/AttachPopupView$3;->val$rect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->top:I

    iget-object v2, p0, Lcom/lxj/xpopup/core/AttachPopupView$3;->this$0:Lcom/lxj/xpopup/core/AttachPopupView;

    invoke-virtual {v2}, Lcom/lxj/xpopup/core/AttachPopupView;->getPopupContentView()Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getMeasuredHeight()I

    move-result v2

    sub-int/2addr v1, v2

    iget-object v2, p0, Lcom/lxj/xpopup/core/AttachPopupView$3;->this$0:Lcom/lxj/xpopup/core/AttachPopupView;

    iget v2, v2, Lcom/lxj/xpopup/core/AttachPopupView;->defaultOffsetY:I

    sub-int/2addr v1, v2

    int-to-float v1, v1

    iput v1, v0, Lcom/lxj/xpopup/core/AttachPopupView;->translationY:F

    goto :goto_3

    .line 204
    :cond_4
    iget-object v0, p0, Lcom/lxj/xpopup/core/AttachPopupView$3;->this$0:Lcom/lxj/xpopup/core/AttachPopupView;

    iget-object v1, p0, Lcom/lxj/xpopup/core/AttachPopupView$3;->val$rect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->bottom:I

    iget-object v2, p0, Lcom/lxj/xpopup/core/AttachPopupView$3;->this$0:Lcom/lxj/xpopup/core/AttachPopupView;

    iget v2, v2, Lcom/lxj/xpopup/core/AttachPopupView;->defaultOffsetY:I

    add-int/2addr v1, v2

    int-to-float v1, v1

    iput v1, v0, Lcom/lxj/xpopup/core/AttachPopupView;->translationY:F

    .line 206
    :goto_3
    iget-object v0, p0, Lcom/lxj/xpopup/core/AttachPopupView$3;->this$0:Lcom/lxj/xpopup/core/AttachPopupView;

    invoke-virtual {v0}, Lcom/lxj/xpopup/core/AttachPopupView;->getPopupContentView()Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/lxj/xpopup/core/AttachPopupView$3;->this$0:Lcom/lxj/xpopup/core/AttachPopupView;

    iget v1, v1, Lcom/lxj/xpopup/core/AttachPopupView;->translationX:F

    invoke-virtual {v0, v1}, Landroid/view/View;->setTranslationX(F)V

    .line 207
    iget-object v0, p0, Lcom/lxj/xpopup/core/AttachPopupView$3;->this$0:Lcom/lxj/xpopup/core/AttachPopupView;

    invoke-virtual {v0}, Lcom/lxj/xpopup/core/AttachPopupView;->getPopupContentView()Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/lxj/xpopup/core/AttachPopupView$3;->this$0:Lcom/lxj/xpopup/core/AttachPopupView;

    iget v1, v1, Lcom/lxj/xpopup/core/AttachPopupView;->translationY:F

    invoke-virtual {v0, v1}, Landroid/view/View;->setTranslationY(F)V

    return-void
.end method
