.class final Lcom/lzf/easyfloat/anim/AppFloatDefaultAnimator$enterAnim$1;
.super Ljava/lang/Object;
.source "AppFloatDefaultAnimator.kt"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lzf/easyfloat/anim/AppFloatDefaultAnimator;->enterAnim(Landroid/view/View;Landroid/view/WindowManager$LayoutParams;Landroid/view/WindowManager;Lcom/lzf/easyfloat/enums/SidePattern;)Landroid/animation/Animator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000\u0010\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0010\u0000\u001a\u00020\u00012\u000e\u0010\u0002\u001a\n \u0004*\u0004\u0018\u00010\u00030\u0003H\n\u00a2\u0006\u0002\u0008\u0005"
    }
    d2 = {
        "<anonymous>",
        "",
        "it",
        "Landroid/animation/ValueAnimator;",
        "kotlin.jvm.PlatformType",
        "onAnimationUpdate"
    }
    k = 0x3
    mv = {
        0x1,
        0x1,
        0xf
    }
.end annotation


# instance fields
.field final synthetic $params:Landroid/view/WindowManager$LayoutParams;

.field final synthetic $view:Landroid/view/View;

.field final synthetic $windowManager:Landroid/view/WindowManager;


# direct methods
.method constructor <init>(Landroid/view/WindowManager$LayoutParams;Landroid/view/WindowManager;Landroid/view/View;)V
    .locals 0

    iput-object p1, p0, Lcom/lzf/easyfloat/anim/AppFloatDefaultAnimator$enterAnim$1;->$params:Landroid/view/WindowManager$LayoutParams;

    iput-object p2, p0, Lcom/lzf/easyfloat/anim/AppFloatDefaultAnimator$enterAnim$1;->$windowManager:Landroid/view/WindowManager;

    iput-object p3, p0, Lcom/lzf/easyfloat/anim/AppFloatDefaultAnimator$enterAnim$1;->$view:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 2

    .line 27
    iget-object v0, p0, Lcom/lzf/easyfloat/anim/AppFloatDefaultAnimator$enterAnim$1;->$params:Landroid/view/WindowManager$LayoutParams;

    const-string v1, "it"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_0

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 28
    iget-object p1, p0, Lcom/lzf/easyfloat/anim/AppFloatDefaultAnimator$enterAnim$1;->$windowManager:Landroid/view/WindowManager;

    iget-object v0, p0, Lcom/lzf/easyfloat/anim/AppFloatDefaultAnimator$enterAnim$1;->$view:Landroid/view/View;

    iget-object v1, p0, Lcom/lzf/easyfloat/anim/AppFloatDefaultAnimator$enterAnim$1;->$params:Landroid/view/WindowManager$LayoutParams;

    check-cast v1, Landroid/view/ViewGroup$LayoutParams;

    invoke-interface {p1, v0, v1}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void

    .line 27
    :cond_0
    new-instance p1, Lkotlin/TypeCastException;

    const-string v0, "null cannot be cast to non-null type kotlin.Int"

    invoke-direct {p1, v0}, Lkotlin/TypeCastException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
