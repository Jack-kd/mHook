.class public Lcom/lzf/easyfloat/anim/AppFloatDefaultAnimator;
.super Ljava/lang/Object;
.source "AppFloatDefaultAnimator.kt"

# interfaces
.implements Lcom/lzf/easyfloat/interfaces/OnAppFloatAnimator;


# annotations
.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u00002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\u0008\u0016\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J*\u0010\u0003\u001a\u0004\u0018\u00010\u00042\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u000cH\u0016J*\u0010\r\u001a\u0004\u0018\u00010\u00042\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u000cH\u0016J \u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\nH\u0002\u00a8\u0006\u0010"
    }
    d2 = {
        "Lcom/lzf/easyfloat/anim/AppFloatDefaultAnimator;",
        "Lcom/lzf/easyfloat/interfaces/OnAppFloatAnimator;",
        "()V",
        "enterAnim",
        "Landroid/animation/Animator;",
        "view",
        "Landroid/view/View;",
        "params",
        "Landroid/view/WindowManager$LayoutParams;",
        "windowManager",
        "Landroid/view/WindowManager;",
        "sidePattern",
        "Lcom/lzf/easyfloat/enums/SidePattern;",
        "exitAnim",
        "initValue",
        "",
        "easyfloat_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x1,
        0xf
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final initValue(Landroid/view/View;Landroid/view/WindowManager$LayoutParams;Landroid/view/WindowManager;)I
    .locals 2

    .line 53
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 54
    invoke-interface {p3}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p3

    invoke-virtual {p3, v0}, Landroid/view/Display;->getRectSize(Landroid/graphics/Rect;)V

    .line 55
    iget p2, p2, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 56
    iget p3, v0, Landroid/graphics/Rect;->right:I

    invoke-virtual {p1}, Landroid/view/View;->getRight()I

    move-result v1

    add-int/2addr v1, p2

    sub-int/2addr p3, v1

    if-ge p2, p3, :cond_0

    .line 57
    invoke-virtual {p1}, Landroid/view/View;->getRight()I

    move-result p1

    neg-int p1, p1

    return p1

    :cond_0
    iget p1, v0, Landroid/graphics/Rect;->right:I

    return p1
.end method


# virtual methods
.method public enterAnim(Landroid/view/View;Landroid/view/WindowManager$LayoutParams;Landroid/view/WindowManager;Lcom/lzf/easyfloat/enums/SidePattern;)Landroid/animation/Animator;
    .locals 2

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "params"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "windowManager"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "sidePattern"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 24
    invoke-direct {p0, p1, p2, p3}, Lcom/lzf/easyfloat/anim/AppFloatDefaultAnimator;->initValue(Landroid/view/View;Landroid/view/WindowManager$LayoutParams;Landroid/view/WindowManager;)I

    move-result p4

    .line 25
    iget v0, p2, Landroid/view/WindowManager$LayoutParams;->x:I

    filled-new-array {p4, v0}, [I

    move-result-object p4

    invoke-static {p4}, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;

    move-result-object p4

    const-wide/16 v0, 0x1f4

    invoke-virtual {p4, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    move-result-object p4

    .line 26
    new-instance v0, Lcom/lzf/easyfloat/anim/AppFloatDefaultAnimator$enterAnim$1;

    invoke-direct {v0, p2, p3, p1}, Lcom/lzf/easyfloat/anim/AppFloatDefaultAnimator$enterAnim$1;-><init>(Landroid/view/WindowManager$LayoutParams;Landroid/view/WindowManager;Landroid/view/View;)V

    check-cast v0, Landroid/animation/ValueAnimator$AnimatorUpdateListener;

    invoke-virtual {p4, v0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 30
    check-cast p4, Landroid/animation/Animator;

    return-object p4
.end method

.method public exitAnim(Landroid/view/View;Landroid/view/WindowManager$LayoutParams;Landroid/view/WindowManager;Lcom/lzf/easyfloat/enums/SidePattern;)Landroid/animation/Animator;
    .locals 2

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "params"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "windowManager"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "sidePattern"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 39
    invoke-direct {p0, p1, p2, p3}, Lcom/lzf/easyfloat/anim/AppFloatDefaultAnimator;->initValue(Landroid/view/View;Landroid/view/WindowManager$LayoutParams;Landroid/view/WindowManager;)I

    move-result p4

    .line 40
    iget v0, p2, Landroid/view/WindowManager$LayoutParams;->x:I

    filled-new-array {v0, p4}, [I

    move-result-object p4

    invoke-static {p4}, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;

    move-result-object p4

    const-wide/16 v0, 0x1f4

    invoke-virtual {p4, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    move-result-object p4

    .line 41
    new-instance v0, Lcom/lzf/easyfloat/anim/AppFloatDefaultAnimator$exitAnim$1;

    invoke-direct {v0, p2, p3, p1}, Lcom/lzf/easyfloat/anim/AppFloatDefaultAnimator$exitAnim$1;-><init>(Landroid/view/WindowManager$LayoutParams;Landroid/view/WindowManager;Landroid/view/View;)V

    check-cast v0, Landroid/animation/ValueAnimator$AnimatorUpdateListener;

    invoke-virtual {p4, v0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 45
    check-cast p4, Landroid/animation/Animator;

    return-object p4
.end method
