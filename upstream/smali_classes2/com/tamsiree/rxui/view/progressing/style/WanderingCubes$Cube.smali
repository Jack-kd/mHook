.class Lcom/tamsiree/rxui/view/progressing/style/WanderingCubes$Cube;
.super Lcom/tamsiree/rxui/view/progressing/sprite/RectSprite;
.source "WanderingCubes.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tamsiree/rxui/view/progressing/style/WanderingCubes;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Cube"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tamsiree/rxui/view/progressing/style/WanderingCubes;


# direct methods
.method private constructor <init>(Lcom/tamsiree/rxui/view/progressing/style/WanderingCubes;)V
    .locals 0

    .line 45
    iput-object p1, p0, Lcom/tamsiree/rxui/view/progressing/style/WanderingCubes$Cube;->this$0:Lcom/tamsiree/rxui/view/progressing/style/WanderingCubes;

    invoke-direct {p0}, Lcom/tamsiree/rxui/view/progressing/sprite/RectSprite;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/tamsiree/rxui/view/progressing/style/WanderingCubes;Lcom/tamsiree/rxui/view/progressing/style/WanderingCubes$1;)V
    .locals 0

    .line 45
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/progressing/style/WanderingCubes$Cube;-><init>(Lcom/tamsiree/rxui/view/progressing/style/WanderingCubes;)V

    return-void
.end method


# virtual methods
.method public onCreateAnimation()Landroid/animation/ValueAnimator;
    .locals 4

    const/4 v0, 0x6

    .line 48
    new-array v1, v0, [F

    fill-array-data v1, :array_0

    .line 49
    new-instance v2, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;

    invoke-direct {v2, p0}, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;-><init>(Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;)V

    new-array v3, v0, [I

    fill-array-data v3, :array_1

    .line 50
    invoke-virtual {v2, v1, v3}, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;->rotate([F[I)Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;

    move-result-object v2

    new-array v3, v0, [F

    fill-array-data v3, :array_2

    .line 51
    invoke-virtual {v2, v1, v3}, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;->translateXPercentage([F[F)Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;

    move-result-object v2

    new-array v3, v0, [F

    fill-array-data v3, :array_3

    .line 52
    invoke-virtual {v2, v1, v3}, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;->translateYPercentage([F[F)Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;

    move-result-object v2

    new-array v0, v0, [F

    fill-array-data v0, :array_4

    .line 53
    invoke-virtual {v2, v1, v0}, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;->scale([F[F)Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;

    move-result-object v0

    const-wide/16 v2, 0x708

    .line 54
    invoke-virtual {v0, v2, v3}, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;->duration(J)Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;

    move-result-object v0

    .line 55
    invoke-virtual {v0, v1}, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;->easeInOut([F)Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;

    move-result-object v0

    .line 56
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;->build()Landroid/animation/ObjectAnimator;

    move-result-object v0

    return-object v0

    :array_0
    .array-data 4
        0x0
        0x3e800000    # 0.25f
        0x3f000000    # 0.5f
        0x3f028f5c    # 0.51f
        0x3f400000    # 0.75f
        0x3f800000    # 1.0f
    .end array-data

    :array_1
    .array-data 4
        0x0
        -0x5a
        -0xb3
        -0xb4
        -0x10e
        -0x168
    .end array-data

    :array_2
    .array-data 4
        0x0
        0x3f400000    # 0.75f
        0x3f400000    # 0.75f
        0x3f400000    # 0.75f
        0x0
        0x0
    .end array-data

    :array_3
    .array-data 4
        0x0
        0x0
        0x3f400000    # 0.75f
        0x3f400000    # 0.75f
        0x3f400000    # 0.75f
        0x0
    .end array-data

    :array_4
    .array-data 4
        0x3f800000    # 1.0f
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
    .end array-data
.end method
