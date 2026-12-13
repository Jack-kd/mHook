.class public Lcom/tamsiree/rxui/view/progressing/style/ChasingDots;
.super Lcom/tamsiree/rxui/view/progressing/sprite/SpriteContainer;
.source "ChasingDots.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tamsiree/rxui/view/progressing/style/ChasingDots$Dot;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/progressing/sprite/SpriteContainer;-><init>()V

    return-void
.end method


# virtual methods
.method protected onBoundsChange(Landroid/graphics/Rect;)V
    .locals 6

    .line 45
    invoke-super {p0, p1}, Lcom/tamsiree/rxui/view/progressing/sprite/SpriteContainer;->onBoundsChange(Landroid/graphics/Rect;)V

    .line 46
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/progressing/style/ChasingDots;->clipSquare(Landroid/graphics/Rect;)Landroid/graphics/Rect;

    move-result-object p1

    .line 47
    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v0

    int-to-float v0, v0

    const v1, 0x3f19999a    # 0.6f

    mul-float/2addr v0, v1

    float-to-int v0, v0

    const/4 v1, 0x0

    .line 48
    invoke-virtual {p0, v1}, Lcom/tamsiree/rxui/view/progressing/style/ChasingDots;->getChildAt(I)Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;

    move-result-object v1

    iget v2, p1, Landroid/graphics/Rect;->right:I

    sub-int/2addr v2, v0

    iget v3, p1, Landroid/graphics/Rect;->top:I

    iget v4, p1, Landroid/graphics/Rect;->right:I

    iget v5, p1, Landroid/graphics/Rect;->top:I

    add-int/2addr v5, v0

    invoke-virtual {v1, v2, v3, v4, v5}, Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;->setDrawBounds(IIII)V

    const/4 v1, 0x1

    .line 54
    invoke-virtual {p0, v1}, Lcom/tamsiree/rxui/view/progressing/style/ChasingDots;->getChildAt(I)Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;

    move-result-object v1

    iget v2, p1, Landroid/graphics/Rect;->right:I

    sub-int/2addr v2, v0

    iget v3, p1, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v3, v0

    iget v0, p1, Landroid/graphics/Rect;->right:I

    iget p1, p1, Landroid/graphics/Rect;->bottom:I

    invoke-virtual {v1, v2, v3, v0, p1}, Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;->setDrawBounds(IIII)V

    return-void
.end method

.method public varargs onChildCreated([Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;)V
    .locals 1

    .line 29
    invoke-super {p0, p1}, Lcom/tamsiree/rxui/view/progressing/sprite/SpriteContainer;->onChildCreated([Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;)V

    const/4 v0, 0x1

    .line 30
    aget-object p1, p1, v0

    const/16 v0, -0x3e8

    invoke-virtual {p1, v0}, Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;->setAnimationDelay(I)Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;

    return-void
.end method

.method public onCreateAnimation()Landroid/animation/ValueAnimator;
    .locals 4

    const/4 v0, 0x2

    .line 35
    new-array v0, v0, [F

    fill-array-data v0, :array_0

    .line 36
    new-instance v1, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;

    invoke-direct {v1, p0}, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;-><init>(Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;)V

    const/4 v2, 0x0

    const/16 v3, 0x168

    filled-new-array {v2, v3}, [I

    move-result-object v2

    .line 37
    invoke-virtual {v1, v0, v2}, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;->rotate([F[I)Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;

    move-result-object v0

    const-wide/16 v1, 0x7d0

    .line 38
    invoke-virtual {v0, v1, v2}, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;->duration(J)Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;

    move-result-object v0

    new-instance v1, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v1}, Landroid/view/animation/LinearInterpolator;-><init>()V

    .line 39
    invoke-virtual {v0, v1}, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;->interpolator(Landroid/view/animation/Interpolator;)Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;

    move-result-object v0

    .line 40
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;->build()Landroid/animation/ObjectAnimator;

    move-result-object v0

    return-object v0

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public onCreateChild()[Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;
    .locals 3

    const/4 v0, 0x2

    .line 21
    new-array v0, v0, [Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;

    new-instance v1, Lcom/tamsiree/rxui/view/progressing/style/ChasingDots$Dot;

    invoke-direct {v1, p0}, Lcom/tamsiree/rxui/view/progressing/style/ChasingDots$Dot;-><init>(Lcom/tamsiree/rxui/view/progressing/style/ChasingDots;)V

    const/4 v2, 0x0

    aput-object v1, v0, v2

    new-instance v1, Lcom/tamsiree/rxui/view/progressing/style/ChasingDots$Dot;

    invoke-direct {v1, p0}, Lcom/tamsiree/rxui/view/progressing/style/ChasingDots$Dot;-><init>(Lcom/tamsiree/rxui/view/progressing/style/ChasingDots;)V

    const/4 v2, 0x1

    aput-object v1, v0, v2

    return-object v0
.end method
