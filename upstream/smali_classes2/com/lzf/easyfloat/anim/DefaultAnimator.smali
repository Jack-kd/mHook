.class public Lcom/lzf/easyfloat/anim/DefaultAnimator;
.super Ljava/lang/Object;
.source "DefaultAnimator.kt"

# interfaces
.implements Lcom/lzf/easyfloat/interfaces/OnFloatAnimator;


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nDefaultAnimator.kt\nKotlin\n*S Kotlin\n*F\n+ 1 DefaultAnimator.kt\ncom/lzf/easyfloat/anim/DefaultAnimator\n*L\n1#1,122:1\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000L\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\u0010\u0007\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0004\u0008\u0016\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J*\u0010\r\u001a\u0014\u0012\u0004\u0012\u00020\u000f\u0012\u0004\u0012\u00020\u0010\u0012\u0004\u0012\u00020\u00100\u000e2\u0006\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u0013\u001a\u00020\u0014H\u0002J\u0010\u0010\u0015\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u0012H\u0002J\"\u0010\u0016\u001a\u0004\u0018\u00010\u00172\u0006\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u0018\u001a\u00020\u00192\u0006\u0010\u0013\u001a\u00020\u0014H\u0016J\"\u0010\u001a\u001a\u0004\u0018\u00010\u00172\u0006\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u0018\u001a\u00020\u00192\u0006\u0010\u0013\u001a\u00020\u0014H\u0016J\u0018\u0010\u001b\u001a\u00020\u001c2\u0006\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u0018\u001a\u00020\u0019H\u0002J\u0010\u0010\u001d\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u0012H\u0002J\u0010\u0010\u001e\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u0012H\u0002J\u0010\u0010\u001f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u0012H\u0002R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006 "
    }
    d2 = {
        "Lcom/lzf/easyfloat/anim/DefaultAnimator;",
        "Lcom/lzf/easyfloat/interfaces/OnFloatAnimator;",
        "()V",
        "bottomDistance",
        "",
        "floatRect",
        "Landroid/graphics/Rect;",
        "leftDistance",
        "minX",
        "minY",
        "parentRect",
        "rightDistance",
        "topDistance",
        "animTriple",
        "Lkotlin/Triple;",
        "",
        "",
        "view",
        "Landroid/view/View;",
        "sidePattern",
        "Lcom/lzf/easyfloat/enums/SidePattern;",
        "bottomValue",
        "enterAnim",
        "Landroid/animation/Animator;",
        "parentView",
        "Landroid/view/ViewGroup;",
        "exitAnim",
        "initValue",
        "",
        "leftValue",
        "rightValue",
        "topValue",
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
.field private bottomDistance:I

.field private floatRect:Landroid/graphics/Rect;

.field private leftDistance:I

.field private minX:I

.field private minY:I

.field private parentRect:Landroid/graphics/Rect;

.field private rightDistance:I

.field private topDistance:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/lzf/easyfloat/anim/DefaultAnimator;->floatRect:Landroid/graphics/Rect;

    .line 30
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/lzf/easyfloat/anim/DefaultAnimator;->parentRect:Landroid/graphics/Rect;

    return-void
.end method

.method private final animTriple(Landroid/view/View;Lcom/lzf/easyfloat/enums/SidePattern;)Lkotlin/Triple;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Lcom/lzf/easyfloat/enums/SidePattern;",
            ")",
            "Lkotlin/Triple<",
            "Ljava/lang/String;",
            "Ljava/lang/Float;",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation

    .line 57
    sget-object v0, Lcom/lzf/easyfloat/anim/DefaultAnimator$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p2}, Lcom/lzf/easyfloat/enums/SidePattern;->ordinal()I

    move-result p2

    aget p2, v0, p2

    const-string v0, "translationY"

    const-string v1, "translationX"

    packed-switch p2, :pswitch_data_0

    .line 84
    iget p2, p0, Lcom/lzf/easyfloat/anim/DefaultAnimator;->minX:I

    iget v2, p0, Lcom/lzf/easyfloat/anim/DefaultAnimator;->minY:I

    if-gt p2, v2, :cond_3

    .line 86
    iget p2, p0, Lcom/lzf/easyfloat/anim/DefaultAnimator;->leftDistance:I

    iget v0, p0, Lcom/lzf/easyfloat/anim/DefaultAnimator;->rightDistance:I

    if-ge p2, v0, :cond_2

    invoke-direct {p0, p1}, Lcom/lzf/easyfloat/anim/DefaultAnimator;->leftValue(Landroid/view/View;)F

    move-result p2

    goto :goto_0

    .line 81
    :pswitch_0
    iget p2, p0, Lcom/lzf/easyfloat/anim/DefaultAnimator;->topDistance:I

    iget v2, p0, Lcom/lzf/easyfloat/anim/DefaultAnimator;->bottomDistance:I

    if-ge p2, v2, :cond_0

    invoke-direct {p0, p1}, Lcom/lzf/easyfloat/anim/DefaultAnimator;->topValue(Landroid/view/View;)F

    move-result p2

    goto :goto_1

    :cond_0
    invoke-direct {p0, p1}, Lcom/lzf/easyfloat/anim/DefaultAnimator;->bottomValue(Landroid/view/View;)F

    move-result p2

    goto :goto_1

    .line 77
    :pswitch_1
    iget p2, p0, Lcom/lzf/easyfloat/anim/DefaultAnimator;->leftDistance:I

    iget v0, p0, Lcom/lzf/easyfloat/anim/DefaultAnimator;->rightDistance:I

    if-ge p2, v0, :cond_1

    invoke-direct {p0, p1}, Lcom/lzf/easyfloat/anim/DefaultAnimator;->leftValue(Landroid/view/View;)F

    move-result p2

    goto :goto_0

    :cond_1
    invoke-direct {p0, p1}, Lcom/lzf/easyfloat/anim/DefaultAnimator;->rightValue(Landroid/view/View;)F

    move-result p2

    goto :goto_0

    .line 72
    :pswitch_2
    invoke-direct {p0, p1}, Lcom/lzf/easyfloat/anim/DefaultAnimator;->rightValue(Landroid/view/View;)F

    move-result p2

    goto :goto_1

    .line 68
    :pswitch_3
    invoke-direct {p0, p1}, Lcom/lzf/easyfloat/anim/DefaultAnimator;->topValue(Landroid/view/View;)F

    move-result p2

    goto :goto_1

    .line 64
    :pswitch_4
    invoke-direct {p0, p1}, Lcom/lzf/easyfloat/anim/DefaultAnimator;->rightValue(Landroid/view/View;)F

    move-result p2

    goto :goto_0

    .line 60
    :pswitch_5
    invoke-direct {p0, p1}, Lcom/lzf/easyfloat/anim/DefaultAnimator;->leftValue(Landroid/view/View;)F

    move-result p2

    :goto_0
    move-object v0, v1

    goto :goto_1

    .line 86
    :cond_2
    invoke-direct {p0, p1}, Lcom/lzf/easyfloat/anim/DefaultAnimator;->rightValue(Landroid/view/View;)F

    move-result p2

    goto :goto_0

    .line 89
    :cond_3
    iget p2, p0, Lcom/lzf/easyfloat/anim/DefaultAnimator;->topDistance:I

    iget v2, p0, Lcom/lzf/easyfloat/anim/DefaultAnimator;->bottomDistance:I

    if-ge p2, v2, :cond_4

    invoke-direct {p0, p1}, Lcom/lzf/easyfloat/anim/DefaultAnimator;->topValue(Landroid/view/View;)F

    move-result p2

    goto :goto_1

    :cond_4
    invoke-direct {p0, p1}, Lcom/lzf/easyfloat/anim/DefaultAnimator;->bottomValue(Landroid/view/View;)F

    move-result p2

    .line 93
    :goto_1
    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-virtual {p1}, Landroid/view/View;->getTranslationX()F

    move-result p1

    goto :goto_2

    :cond_5
    invoke-virtual {p1}, Landroid/view/View;->getTranslationY()F

    move-result p1

    .line 94
    :goto_2
    new-instance v1, Lkotlin/Triple;

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-direct {v1, v0, p2, p1}, Lkotlin/Triple;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v1

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5
        :pswitch_5
        :pswitch_4
        :pswitch_4
        :pswitch_3
        :pswitch_3
        :pswitch_2
        :pswitch_2
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method private final bottomValue(Landroid/view/View;)F
    .locals 2

    .line 103
    iget v0, p0, Lcom/lzf/easyfloat/anim/DefaultAnimator;->bottomDistance:I

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v1

    add-int/2addr v0, v1

    int-to-float v0, v0

    invoke-virtual {p1}, Landroid/view/View;->getTranslationY()F

    move-result p1

    add-float/2addr v0, p1

    return v0
.end method

.method private final initValue(Landroid/view/View;Landroid/view/ViewGroup;)V
    .locals 1

    .line 110
    iget-object v0, p0, Lcom/lzf/easyfloat/anim/DefaultAnimator;->floatRect:Landroid/graphics/Rect;

    invoke-virtual {p1, v0}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    .line 111
    iget-object p1, p0, Lcom/lzf/easyfloat/anim/DefaultAnimator;->parentRect:Landroid/graphics/Rect;

    invoke-virtual {p2, p1}, Landroid/view/ViewGroup;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    .line 113
    iget-object p1, p0, Lcom/lzf/easyfloat/anim/DefaultAnimator;->floatRect:Landroid/graphics/Rect;

    iget p1, p1, Landroid/graphics/Rect;->left:I

    iput p1, p0, Lcom/lzf/easyfloat/anim/DefaultAnimator;->leftDistance:I

    .line 114
    iget-object p1, p0, Lcom/lzf/easyfloat/anim/DefaultAnimator;->parentRect:Landroid/graphics/Rect;

    iget p1, p1, Landroid/graphics/Rect;->right:I

    iget-object p2, p0, Lcom/lzf/easyfloat/anim/DefaultAnimator;->floatRect:Landroid/graphics/Rect;

    iget p2, p2, Landroid/graphics/Rect;->right:I

    sub-int/2addr p1, p2

    iput p1, p0, Lcom/lzf/easyfloat/anim/DefaultAnimator;->rightDistance:I

    .line 115
    iget-object p1, p0, Lcom/lzf/easyfloat/anim/DefaultAnimator;->floatRect:Landroid/graphics/Rect;

    iget p1, p1, Landroid/graphics/Rect;->top:I

    iget-object p2, p0, Lcom/lzf/easyfloat/anim/DefaultAnimator;->parentRect:Landroid/graphics/Rect;

    iget p2, p2, Landroid/graphics/Rect;->top:I

    sub-int/2addr p1, p2

    iput p1, p0, Lcom/lzf/easyfloat/anim/DefaultAnimator;->topDistance:I

    .line 116
    iget-object p1, p0, Lcom/lzf/easyfloat/anim/DefaultAnimator;->parentRect:Landroid/graphics/Rect;

    iget p1, p1, Landroid/graphics/Rect;->bottom:I

    iget-object p2, p0, Lcom/lzf/easyfloat/anim/DefaultAnimator;->floatRect:Landroid/graphics/Rect;

    iget p2, p2, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr p1, p2

    iput p1, p0, Lcom/lzf/easyfloat/anim/DefaultAnimator;->bottomDistance:I

    .line 118
    iget p1, p0, Lcom/lzf/easyfloat/anim/DefaultAnimator;->leftDistance:I

    iget p2, p0, Lcom/lzf/easyfloat/anim/DefaultAnimator;->rightDistance:I

    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    iput p1, p0, Lcom/lzf/easyfloat/anim/DefaultAnimator;->minX:I

    .line 119
    iget p1, p0, Lcom/lzf/easyfloat/anim/DefaultAnimator;->topDistance:I

    iget p2, p0, Lcom/lzf/easyfloat/anim/DefaultAnimator;->bottomDistance:I

    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    iput p1, p0, Lcom/lzf/easyfloat/anim/DefaultAnimator;->minY:I

    return-void
.end method

.method private final leftValue(Landroid/view/View;)F
    .locals 2

    .line 97
    iget v0, p0, Lcom/lzf/easyfloat/anim/DefaultAnimator;->leftDistance:I

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v1

    add-int/2addr v0, v1

    neg-int v0, v0

    int-to-float v0, v0

    invoke-virtual {p1}, Landroid/view/View;->getTranslationX()F

    move-result p1

    add-float/2addr v0, p1

    return v0
.end method

.method private final rightValue(Landroid/view/View;)F
    .locals 2

    .line 99
    iget v0, p0, Lcom/lzf/easyfloat/anim/DefaultAnimator;->rightDistance:I

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v1

    add-int/2addr v0, v1

    int-to-float v0, v0

    invoke-virtual {p1}, Landroid/view/View;->getTranslationX()F

    move-result p1

    add-float/2addr v0, p1

    return v0
.end method

.method private final topValue(Landroid/view/View;)F
    .locals 2

    .line 101
    iget v0, p0, Lcom/lzf/easyfloat/anim/DefaultAnimator;->topDistance:I

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v1

    add-int/2addr v0, v1

    neg-int v0, v0

    int-to-float v0, v0

    invoke-virtual {p1}, Landroid/view/View;->getTranslationY()F

    move-result p1

    add-float/2addr v0, p1

    return v0
.end method


# virtual methods
.method public enterAnim(Landroid/view/View;Landroid/view/ViewGroup;Lcom/lzf/easyfloat/enums/SidePattern;)Landroid/animation/Animator;
    .locals 3

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "parentView"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "sidePattern"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 37
    invoke-direct {p0, p1, p2}, Lcom/lzf/easyfloat/anim/DefaultAnimator;->initValue(Landroid/view/View;Landroid/view/ViewGroup;)V

    .line 38
    invoke-direct {p0, p1, p3}, Lcom/lzf/easyfloat/anim/DefaultAnimator;->animTriple(Landroid/view/View;Lcom/lzf/easyfloat/enums/SidePattern;)Lkotlin/Triple;

    move-result-object p2

    invoke-virtual {p2}, Lkotlin/Triple;->component1()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/String;

    invoke-virtual {p2}, Lkotlin/Triple;->component2()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    invoke-virtual {p2}, Lkotlin/Triple;->component3()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->floatValue()F

    move-result p2

    const/4 v1, 0x2

    .line 39
    new-array v1, v1, [F

    const/4 v2, 0x0

    aput v0, v1, v2

    const/4 v0, 0x1

    aput p2, v1, v0

    invoke-static {p1, p3, v1}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object p1

    const-wide/16 p2, 0x1f4

    invoke-virtual {p1, p2, p3}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    move-result-object p1

    check-cast p1, Landroid/animation/Animator;

    return-object p1
.end method

.method public exitAnim(Landroid/view/View;Landroid/view/ViewGroup;Lcom/lzf/easyfloat/enums/SidePattern;)Landroid/animation/Animator;
    .locals 3

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "parentView"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "sidePattern"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 47
    invoke-direct {p0, p1, p2}, Lcom/lzf/easyfloat/anim/DefaultAnimator;->initValue(Landroid/view/View;Landroid/view/ViewGroup;)V

    .line 48
    invoke-direct {p0, p1, p3}, Lcom/lzf/easyfloat/anim/DefaultAnimator;->animTriple(Landroid/view/View;Lcom/lzf/easyfloat/enums/SidePattern;)Lkotlin/Triple;

    move-result-object p2

    invoke-virtual {p2}, Lkotlin/Triple;->component1()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/String;

    invoke-virtual {p2}, Lkotlin/Triple;->component2()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    invoke-virtual {p2}, Lkotlin/Triple;->component3()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->floatValue()F

    move-result p2

    const/4 v1, 0x2

    .line 49
    new-array v1, v1, [F

    const/4 v2, 0x0

    aput p2, v1, v2

    const/4 p2, 0x1

    aput v0, v1, p2

    invoke-static {p1, p3, v1}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object p1

    const-wide/16 p2, 0x1f4

    invoke-virtual {p1, p2, p3}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    move-result-object p1

    check-cast p1, Landroid/animation/Animator;

    return-object p1
.end method
