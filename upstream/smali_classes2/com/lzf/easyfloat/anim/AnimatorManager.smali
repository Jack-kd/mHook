.class public final Lcom/lzf/easyfloat/anim/AnimatorManager;
.super Ljava/lang/Object;
.source "AnimatorManager.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u0000\u0018\u00002\u00020\u0001B\'\u0012\u0008\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\u0006\u0010\u0008\u001a\u00020\t\u00a2\u0006\u0002\u0010\nJ\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u000cJ\u0008\u0010\r\u001a\u0004\u0018\u00010\u000cR\u0010\u0010\u0002\u001a\u0004\u0018\u00010\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u000e"
    }
    d2 = {
        "Lcom/lzf/easyfloat/anim/AnimatorManager;",
        "",
        "onFloatAnimator",
        "Lcom/lzf/easyfloat/interfaces/OnFloatAnimator;",
        "view",
        "Landroid/view/View;",
        "parentView",
        "Landroid/view/ViewGroup;",
        "sidePattern",
        "Lcom/lzf/easyfloat/enums/SidePattern;",
        "(Lcom/lzf/easyfloat/interfaces/OnFloatAnimator;Landroid/view/View;Landroid/view/ViewGroup;Lcom/lzf/easyfloat/enums/SidePattern;)V",
        "enterAnim",
        "Landroid/animation/Animator;",
        "exitAnim",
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
.field private final onFloatAnimator:Lcom/lzf/easyfloat/interfaces/OnFloatAnimator;

.field private final parentView:Landroid/view/ViewGroup;

.field private final sidePattern:Lcom/lzf/easyfloat/enums/SidePattern;

.field private final view:Landroid/view/View;


# direct methods
.method public constructor <init>(Lcom/lzf/easyfloat/interfaces/OnFloatAnimator;Landroid/view/View;Landroid/view/ViewGroup;Lcom/lzf/easyfloat/enums/SidePattern;)V
    .locals 1

    const-string v0, "view"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "parentView"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "sidePattern"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/lzf/easyfloat/anim/AnimatorManager;->onFloatAnimator:Lcom/lzf/easyfloat/interfaces/OnFloatAnimator;

    iput-object p2, p0, Lcom/lzf/easyfloat/anim/AnimatorManager;->view:Landroid/view/View;

    iput-object p3, p0, Lcom/lzf/easyfloat/anim/AnimatorManager;->parentView:Landroid/view/ViewGroup;

    iput-object p4, p0, Lcom/lzf/easyfloat/anim/AnimatorManager;->sidePattern:Lcom/lzf/easyfloat/enums/SidePattern;

    return-void
.end method


# virtual methods
.method public final enterAnim()Landroid/animation/Animator;
    .locals 4

    .line 22
    iget-object v0, p0, Lcom/lzf/easyfloat/anim/AnimatorManager;->onFloatAnimator:Lcom/lzf/easyfloat/interfaces/OnFloatAnimator;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/lzf/easyfloat/anim/AnimatorManager;->view:Landroid/view/View;

    iget-object v2, p0, Lcom/lzf/easyfloat/anim/AnimatorManager;->parentView:Landroid/view/ViewGroup;

    iget-object v3, p0, Lcom/lzf/easyfloat/anim/AnimatorManager;->sidePattern:Lcom/lzf/easyfloat/enums/SidePattern;

    invoke-interface {v0, v1, v2, v3}, Lcom/lzf/easyfloat/interfaces/OnFloatAnimator;->enterAnim(Landroid/view/View;Landroid/view/ViewGroup;Lcom/lzf/easyfloat/enums/SidePattern;)Landroid/animation/Animator;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public final exitAnim()Landroid/animation/Animator;
    .locals 4

    .line 24
    iget-object v0, p0, Lcom/lzf/easyfloat/anim/AnimatorManager;->onFloatAnimator:Lcom/lzf/easyfloat/interfaces/OnFloatAnimator;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/lzf/easyfloat/anim/AnimatorManager;->view:Landroid/view/View;

    iget-object v2, p0, Lcom/lzf/easyfloat/anim/AnimatorManager;->parentView:Landroid/view/ViewGroup;

    iget-object v3, p0, Lcom/lzf/easyfloat/anim/AnimatorManager;->sidePattern:Lcom/lzf/easyfloat/enums/SidePattern;

    invoke-interface {v0, v1, v2, v3}, Lcom/lzf/easyfloat/interfaces/OnFloatAnimator;->exitAnim(Landroid/view/View;Landroid/view/ViewGroup;Lcom/lzf/easyfloat/enums/SidePattern;)Landroid/animation/Animator;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method
