.class public Lcom/tamsiree/rxui/view/progressing/style/RotatingCircle;
.super Lcom/tamsiree/rxui/view/progressing/sprite/CircleSprite;
.source "RotatingCircle.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/progressing/sprite/CircleSprite;-><init>()V

    return-void
.end method


# virtual methods
.method public onCreateAnimation()Landroid/animation/ValueAnimator;
    .locals 5

    const/4 v0, 0x3

    .line 17
    new-array v0, v0, [F

    fill-array-data v0, :array_0

    .line 18
    new-instance v1, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;

    invoke-direct {v1, p0}, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;-><init>(Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;)V

    const/4 v2, 0x0

    const/16 v3, -0xb4

    filled-new-array {v2, v3, v3}, [I

    move-result-object v4

    .line 19
    invoke-virtual {v1, v0, v4}, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;->rotateX([F[I)Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;

    move-result-object v1

    filled-new-array {v2, v2, v3}, [I

    move-result-object v2

    .line 20
    invoke-virtual {v1, v0, v2}, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;->rotateY([F[I)Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;

    move-result-object v1

    const-wide/16 v2, 0x4b0

    .line 21
    invoke-virtual {v1, v2, v3}, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;->duration(J)Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;

    move-result-object v1

    .line 22
    invoke-virtual {v1, v0}, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;->easeInOut([F)Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;

    move-result-object v0

    .line 23
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;->build()Landroid/animation/ObjectAnimator;

    move-result-object v0

    return-object v0

    nop

    :array_0
    .array-data 4
        0x0
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
    .end array-data
.end method
