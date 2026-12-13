.class public Lcom/tamsiree/rxui/view/progressing/style/PulseRing;
.super Lcom/tamsiree/rxui/view/progressing/sprite/RingSprite;
.source "PulseRing.java"


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 16
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/progressing/sprite/RingSprite;-><init>()V

    const/4 v0, 0x0

    .line 17
    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/progressing/style/PulseRing;->setScale(F)V

    return-void
.end method


# virtual methods
.method public onCreateAnimation()Landroid/animation/ValueAnimator;
    .locals 6

    const/4 v0, 0x3

    .line 22
    new-array v1, v0, [F

    fill-array-data v1, :array_0

    .line 23
    new-instance v2, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;

    invoke-direct {v2, p0}, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;-><init>(Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;)V

    new-array v0, v0, [F

    fill-array-data v0, :array_1

    .line 24
    invoke-virtual {v2, v1, v0}, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;->scale([F[F)Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;

    move-result-object v0

    const/16 v2, 0xb2

    const/4 v3, 0x0

    const/16 v4, 0xff

    filled-new-array {v4, v2, v3}, [I

    move-result-object v2

    .line 25
    invoke-virtual {v0, v1, v2}, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;->alpha([F[I)Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;

    move-result-object v0

    const-wide/16 v2, 0x3e8

    .line 26
    invoke-virtual {v0, v2, v3}, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;->duration(J)Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;

    move-result-object v0

    const v2, 0x3f0f5c29    # 0.56f

    const v3, 0x3f4ccccd    # 0.8f

    const v4, 0x3e570a3d    # 0.21f

    const v5, 0x3f07ae14    # 0.53f

    .line 27
    invoke-static {v4, v5, v2, v3, v1}, Lcom/tamsiree/rxui/view/progressing/animation/interpolator/KeyFrameInterpolator;->pathInterpolator(FFFF[F)Lcom/tamsiree/rxui/view/progressing/animation/interpolator/KeyFrameInterpolator;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;->interpolator(Landroid/view/animation/Interpolator;)Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;

    move-result-object v0

    .line 28
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;->build()Landroid/animation/ObjectAnimator;

    move-result-object v0

    return-object v0

    :array_0
    .array-data 4
        0x0
        0x3f333333    # 0.7f
        0x3f800000    # 1.0f
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data
.end method
