.class Lcom/tamsiree/rxui/view/progressing/style/FoldingCube$Cube;
.super Lcom/tamsiree/rxui/view/progressing/sprite/RectSprite;
.source "FoldingCube.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tamsiree/rxui/view/progressing/style/FoldingCube;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Cube"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tamsiree/rxui/view/progressing/style/FoldingCube;


# direct methods
.method constructor <init>(Lcom/tamsiree/rxui/view/progressing/style/FoldingCube;)V
    .locals 0

    .line 82
    iput-object p1, p0, Lcom/tamsiree/rxui/view/progressing/style/FoldingCube$Cube;->this$0:Lcom/tamsiree/rxui/view/progressing/style/FoldingCube;

    invoke-direct {p0}, Lcom/tamsiree/rxui/view/progressing/sprite/RectSprite;-><init>()V

    const/4 p1, 0x0

    .line 83
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/progressing/style/FoldingCube$Cube;->setAlpha(I)V

    const/16 p1, -0xb4

    .line 84
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/progressing/style/FoldingCube$Cube;->setRotateX(I)V

    return-void
.end method


# virtual methods
.method public onCreateAnimation()Landroid/animation/ValueAnimator;
    .locals 4

    const/4 v0, 0x6

    .line 89
    new-array v1, v0, [F

    fill-array-data v1, :array_0

    .line 90
    new-instance v2, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;

    invoke-direct {v2, p0}, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;-><init>(Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;)V

    new-array v3, v0, [I

    fill-array-data v3, :array_1

    .line 91
    invoke-virtual {v2, v1, v3}, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;->alpha([F[I)Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;

    move-result-object v2

    new-array v3, v0, [I

    fill-array-data v3, :array_2

    .line 92
    invoke-virtual {v2, v1, v3}, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;->rotateX([F[I)Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;

    move-result-object v2

    new-array v0, v0, [I

    fill-array-data v0, :array_3

    .line 93
    invoke-virtual {v2, v1, v0}, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;->rotateY([F[I)Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;

    move-result-object v0

    const-wide/16 v1, 0x960

    .line 94
    invoke-virtual {v0, v1, v2}, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;->duration(J)Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;

    move-result-object v0

    new-instance v1, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v1}, Landroid/view/animation/LinearInterpolator;-><init>()V

    .line 95
    invoke-virtual {v0, v1}, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;->interpolator(Landroid/view/animation/Interpolator;)Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;

    move-result-object v0

    .line 96
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;->build()Landroid/animation/ObjectAnimator;

    move-result-object v0

    return-object v0

    :array_0
    .array-data 4
        0x0
        0x3dcccccd    # 0.1f
        0x3e800000    # 0.25f
        0x3f400000    # 0.75f
        0x3f666666    # 0.9f
        0x3f800000    # 1.0f
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x0
        0xff
        0xff
        0x0
        0x0
    .end array-data

    :array_2
    .array-data 4
        -0xb4
        -0xb4
        0x0
        0x0
        0x0
        0x0
    .end array-data

    :array_3
    .array-data 4
        0x0
        0x0
        0x0
        0x0
        0xb4
        0xb4
    .end array-data
.end method
