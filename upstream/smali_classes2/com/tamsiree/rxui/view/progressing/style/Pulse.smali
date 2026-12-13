.class public Lcom/tamsiree/rxui/view/progressing/style/Pulse;
.super Lcom/tamsiree/rxui/view/progressing/sprite/CircleSprite;
.source "Pulse.java"


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 14
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/progressing/sprite/CircleSprite;-><init>()V

    const/4 v0, 0x0

    .line 15
    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/progressing/style/Pulse;->setScale(F)V

    return-void
.end method


# virtual methods
.method public onCreateAnimation()Landroid/animation/ValueAnimator;
    .locals 4

    const/4 v0, 0x2

    .line 20
    new-array v1, v0, [F

    fill-array-data v1, :array_0

    .line 21
    new-instance v2, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;

    invoke-direct {v2, p0}, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;-><init>(Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;)V

    new-array v0, v0, [F

    fill-array-data v0, :array_1

    .line 22
    invoke-virtual {v2, v1, v0}, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;->scale([F[F)Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;

    move-result-object v0

    const/16 v2, 0xff

    const/4 v3, 0x0

    filled-new-array {v2, v3}, [I

    move-result-object v2

    .line 23
    invoke-virtual {v0, v1, v2}, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;->alpha([F[I)Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;

    move-result-object v0

    const-wide/16 v2, 0x3e8

    .line 24
    invoke-virtual {v0, v2, v3}, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;->duration(J)Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;

    move-result-object v0

    .line 25
    invoke-virtual {v0, v1}, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;->easeInOut([F)Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;

    move-result-object v0

    .line 26
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;->build()Landroid/animation/ObjectAnimator;

    move-result-object v0

    return-object v0

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method
