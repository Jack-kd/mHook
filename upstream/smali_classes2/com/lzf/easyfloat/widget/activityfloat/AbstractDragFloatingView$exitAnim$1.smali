.class public final Lcom/lzf/easyfloat/widget/activityfloat/AbstractDragFloatingView$exitAnim$1;
.super Ljava/lang/Object;
.source "AbstractDragFloatingView.kt"

# interfaces
.implements Landroid/animation/Animator$AnimatorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lzf/easyfloat/widget/activityfloat/AbstractDragFloatingView;->exitAnim$easyfloat_release()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000\u0019\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0012\u0010\u0002\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0005H\u0016J\u0012\u0010\u0006\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0005H\u0016J\u0012\u0010\u0007\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0005H\u0016J\u0012\u0010\u0008\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0005H\u0016\u00a8\u0006\t"
    }
    d2 = {
        "com/lzf/easyfloat/widget/activityfloat/AbstractDragFloatingView$exitAnim$1",
        "Landroid/animation/Animator$AnimatorListener;",
        "onAnimationCancel",
        "",
        "animation",
        "Landroid/animation/Animator;",
        "onAnimationEnd",
        "onAnimationRepeat",
        "onAnimationStart",
        "easyfloat_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x1,
        0xf
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lzf/easyfloat/widget/activityfloat/AbstractDragFloatingView;


# direct methods
.method constructor <init>(Lcom/lzf/easyfloat/widget/activityfloat/AbstractDragFloatingView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 374
    iput-object p1, p0, Lcom/lzf/easyfloat/widget/activityfloat/AbstractDragFloatingView$exitAnim$1;->this$0:Lcom/lzf/easyfloat/widget/activityfloat/AbstractDragFloatingView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .locals 0

    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    .line 378
    iget-object p1, p0, Lcom/lzf/easyfloat/widget/activityfloat/AbstractDragFloatingView$exitAnim$1;->this$0:Lcom/lzf/easyfloat/widget/activityfloat/AbstractDragFloatingView;

    invoke-virtual {p1}, Lcom/lzf/easyfloat/widget/activityfloat/AbstractDragFloatingView;->getConfig()Lcom/lzf/easyfloat/data/FloatConfig;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/lzf/easyfloat/data/FloatConfig;->setAnim(Z)V

    .line 379
    iget-object p1, p0, Lcom/lzf/easyfloat/widget/activityfloat/AbstractDragFloatingView$exitAnim$1;->this$0:Lcom/lzf/easyfloat/widget/activityfloat/AbstractDragFloatingView;

    invoke-virtual {p1}, Lcom/lzf/easyfloat/widget/activityfloat/AbstractDragFloatingView;->getConfig()Lcom/lzf/easyfloat/data/FloatConfig;

    move-result-object p1

    invoke-virtual {p1}, Lcom/lzf/easyfloat/data/FloatConfig;->getCallbacks()Lcom/lzf/easyfloat/interfaces/OnFloatCallbacks;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-interface {p1}, Lcom/lzf/easyfloat/interfaces/OnFloatCallbacks;->dismiss()V

    .line 380
    :cond_0
    iget-object p1, p0, Lcom/lzf/easyfloat/widget/activityfloat/AbstractDragFloatingView$exitAnim$1;->this$0:Lcom/lzf/easyfloat/widget/activityfloat/AbstractDragFloatingView;

    invoke-virtual {p1}, Lcom/lzf/easyfloat/widget/activityfloat/AbstractDragFloatingView;->getConfig()Lcom/lzf/easyfloat/data/FloatConfig;

    move-result-object p1

    invoke-virtual {p1}, Lcom/lzf/easyfloat/data/FloatConfig;->getFloatCallbacks()Lcom/lzf/easyfloat/interfaces/FloatCallbacks;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lcom/lzf/easyfloat/interfaces/FloatCallbacks;->getBuilder()Lcom/lzf/easyfloat/interfaces/FloatCallbacks$Builder;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lcom/lzf/easyfloat/interfaces/FloatCallbacks$Builder;->getDismiss$easyfloat_release()Lkotlin/jvm/functions/Function0;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-interface {p1}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lkotlin/Unit;

    .line 381
    :cond_1
    iget-object p1, p0, Lcom/lzf/easyfloat/widget/activityfloat/AbstractDragFloatingView$exitAnim$1;->this$0:Lcom/lzf/easyfloat/widget/activityfloat/AbstractDragFloatingView;

    invoke-static {p1}, Lcom/lzf/easyfloat/widget/activityfloat/AbstractDragFloatingView;->access$getParentView$p(Lcom/lzf/easyfloat/widget/activityfloat/AbstractDragFloatingView;)Landroid/view/ViewGroup;

    move-result-object p1

    if-eqz p1, :cond_2

    iget-object v0, p0, Lcom/lzf/easyfloat/widget/activityfloat/AbstractDragFloatingView$exitAnim$1;->this$0:Lcom/lzf/easyfloat/widget/activityfloat/AbstractDragFloatingView;

    check-cast v0, Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_2
    return-void
.end method

.method public onAnimationRepeat(Landroid/animation/Animator;)V
    .locals 0

    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 1

    .line 387
    iget-object p1, p0, Lcom/lzf/easyfloat/widget/activityfloat/AbstractDragFloatingView$exitAnim$1;->this$0:Lcom/lzf/easyfloat/widget/activityfloat/AbstractDragFloatingView;

    invoke-virtual {p1}, Lcom/lzf/easyfloat/widget/activityfloat/AbstractDragFloatingView;->getConfig()Lcom/lzf/easyfloat/data/FloatConfig;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/lzf/easyfloat/data/FloatConfig;->setAnim(Z)V

    return-void
.end method
