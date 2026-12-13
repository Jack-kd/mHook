.class public final Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator$Config$Companion;
.super Ljava/lang/Object;
.source "RxAbstractPathAnimator.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator$Config;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u0010\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0006H\u0007\u00a8\u0006\u0007"
    }
    d2 = {
        "Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator$Config$Companion;",
        "",
        "()V",
        "fromTypeArray",
        "Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator$Config;",
        "typedArray",
        "Landroid/content/res/TypedArray;",
        "RxUI_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x1,
        0x10
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 74
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    .line 74
    invoke-direct {p0}, Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator$Config$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final fromTypeArray(Landroid/content/res/TypedArray;)Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator$Config;
    .locals 4
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "typedArray"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 77
    new-instance v0, Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator$Config;

    invoke-direct {v0}, Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator$Config;-><init>()V

    .line 78
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    .line 79
    sget v2, Lcom/tamsiree/rxui/R$styleable;->RxHeartLayout_initX:I

    .line 80
    sget v3, Lcom/tamsiree/rxui/R$dimen;->heart_anim_init_x:I

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v3

    int-to-float v3, v3

    .line 79
    invoke-virtual {p1, v2, v3}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v2

    float-to-int v2, v2

    .line 80
    invoke-virtual {v0, v2}, Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator$Config;->setInitX(I)V

    .line 81
    sget v2, Lcom/tamsiree/rxui/R$styleable;->RxHeartLayout_initY:I

    .line 82
    sget v3, Lcom/tamsiree/rxui/R$dimen;->heart_anim_init_y:I

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v3

    int-to-float v3, v3

    .line 81
    invoke-virtual {p1, v2, v3}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v2

    float-to-int v2, v2

    .line 82
    invoke-virtual {v0, v2}, Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator$Config;->setInitY(I)V

    .line 83
    sget v2, Lcom/tamsiree/rxui/R$styleable;->RxHeartLayout_xRand:I

    .line 84
    sget v3, Lcom/tamsiree/rxui/R$dimen;->heart_anim_bezier_x_rand:I

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v3

    int-to-float v3, v3

    .line 83
    invoke-virtual {p1, v2, v3}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v2

    float-to-int v2, v2

    .line 84
    invoke-virtual {v0, v2}, Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator$Config;->setXRand(I)V

    .line 85
    sget v2, Lcom/tamsiree/rxui/R$styleable;->RxHeartLayout_animLength:I

    .line 86
    sget v3, Lcom/tamsiree/rxui/R$dimen;->heart_anim_length:I

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v3

    int-to-float v3, v3

    .line 85
    invoke-virtual {p1, v2, v3}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v2

    float-to-int v2, v2

    .line 86
    invoke-virtual {v0, v2}, Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator$Config;->setAnimLength(I)V

    .line 87
    sget v2, Lcom/tamsiree/rxui/R$styleable;->RxHeartLayout_animLengthRand:I

    .line 88
    sget v3, Lcom/tamsiree/rxui/R$dimen;->heart_anim_length_rand:I

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v3

    int-to-float v3, v3

    .line 87
    invoke-virtual {p1, v2, v3}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v2

    float-to-int v2, v2

    .line 88
    invoke-virtual {v0, v2}, Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator$Config;->setAnimLengthRand(I)V

    .line 89
    sget v2, Lcom/tamsiree/rxui/R$styleable;->RxHeartLayout_bezierFactor:I

    .line 90
    sget v3, Lcom/tamsiree/rxui/R$integer;->heart_anim_bezier_factor:I

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v3

    .line 89
    invoke-virtual {p1, v2, v3}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator$Config;->setBezierFactor(I)V

    .line 91
    sget v2, Lcom/tamsiree/rxui/R$styleable;->RxHeartLayout_xPointFactor:I

    .line 92
    sget v3, Lcom/tamsiree/rxui/R$dimen;->heart_anim_x_point_factor:I

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v3

    int-to-float v3, v3

    .line 91
    invoke-virtual {p1, v2, v3}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v2

    float-to-int v2, v2

    .line 92
    invoke-virtual {v0, v2}, Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator$Config;->setXPointFactor(I)V

    .line 93
    sget v2, Lcom/tamsiree/rxui/R$styleable;->RxHeartLayout_heart_width:I

    .line 94
    sget v3, Lcom/tamsiree/rxui/R$dimen;->heart_size_width:I

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v3

    int-to-float v3, v3

    .line 93
    invoke-virtual {p1, v2, v3}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v2

    float-to-int v2, v2

    .line 94
    iput v2, v0, Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator$Config;->heartWidth:I

    .line 95
    sget v2, Lcom/tamsiree/rxui/R$styleable;->RxHeartLayout_heart_height:I

    .line 96
    sget v3, Lcom/tamsiree/rxui/R$dimen;->heart_size_height:I

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v3

    int-to-float v3, v3

    .line 95
    invoke-virtual {p1, v2, v3}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v2

    float-to-int v2, v2

    .line 96
    iput v2, v0, Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator$Config;->heartHeight:I

    .line 97
    sget v2, Lcom/tamsiree/rxui/R$styleable;->RxHeartLayout_anim_duration:I

    .line 98
    sget v3, Lcom/tamsiree/rxui/R$integer;->anim_duration:I

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    .line 97
    invoke-virtual {p1, v2, v1}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result p1

    iput p1, v0, Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator$Config;->animDuration:I

    return-object v0
.end method
