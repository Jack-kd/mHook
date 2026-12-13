.class final Lcom/lzf/easyfloat/widget/appfloat/TouchUtils$sideAnim$1;
.super Ljava/lang/Object;
.source "TouchUtils.kt"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->sideAnim(Landroid/view/View;Landroid/view/WindowManager$LayoutParams;Landroid/view/WindowManager;)V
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
.field final synthetic $isX:Z

.field final synthetic $params:Landroid/view/WindowManager$LayoutParams;

.field final synthetic $view:Landroid/view/View;

.field final synthetic $windowManager:Landroid/view/WindowManager;


# direct methods
.method constructor <init>(ZLandroid/view/WindowManager$LayoutParams;Landroid/view/WindowManager;Landroid/view/View;)V
    .locals 0

    iput-boolean p1, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils$sideAnim$1;->$isX:Z

    iput-object p2, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils$sideAnim$1;->$params:Landroid/view/WindowManager$LayoutParams;

    iput-object p3, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils$sideAnim$1;->$windowManager:Landroid/view/WindowManager;

    iput-object p4, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils$sideAnim$1;->$view:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 3

    .line 222
    iget-boolean v0, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils$sideAnim$1;->$isX:Z

    const-string v1, "null cannot be cast to non-null type kotlin.Int"

    const-string v2, "it"

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils$sideAnim$1;->$params:Landroid/view/WindowManager$LayoutParams;

    invoke-static {p1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_0

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    goto :goto_0

    :cond_0
    new-instance p1, Lkotlin/TypeCastException;

    invoke-direct {p1, v1}, Lkotlin/TypeCastException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    iget-object v0, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils$sideAnim$1;->$params:Landroid/view/WindowManager$LayoutParams;

    invoke-static {p1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_2

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 223
    :goto_0
    iget-object p1, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils$sideAnim$1;->$windowManager:Landroid/view/WindowManager;

    iget-object v0, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils$sideAnim$1;->$view:Landroid/view/View;

    iget-object v1, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils$sideAnim$1;->$params:Landroid/view/WindowManager$LayoutParams;

    check-cast v1, Landroid/view/ViewGroup$LayoutParams;

    invoke-interface {p1, v0, v1}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void

    .line 222
    :cond_2
    new-instance p1, Lkotlin/TypeCastException;

    invoke-direct {p1, v1}, Lkotlin/TypeCastException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
