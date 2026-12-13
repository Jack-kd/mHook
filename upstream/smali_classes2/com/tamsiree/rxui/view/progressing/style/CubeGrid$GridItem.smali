.class Lcom/tamsiree/rxui/view/progressing/style/CubeGrid$GridItem;
.super Lcom/tamsiree/rxui/view/progressing/sprite/RectSprite;
.source "CubeGrid.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tamsiree/rxui/view/progressing/style/CubeGrid;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "GridItem"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tamsiree/rxui/view/progressing/style/CubeGrid;


# direct methods
.method private constructor <init>(Lcom/tamsiree/rxui/view/progressing/style/CubeGrid;)V
    .locals 0

    .line 47
    iput-object p1, p0, Lcom/tamsiree/rxui/view/progressing/style/CubeGrid$GridItem;->this$0:Lcom/tamsiree/rxui/view/progressing/style/CubeGrid;

    invoke-direct {p0}, Lcom/tamsiree/rxui/view/progressing/sprite/RectSprite;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/tamsiree/rxui/view/progressing/style/CubeGrid;Lcom/tamsiree/rxui/view/progressing/style/CubeGrid$1;)V
    .locals 0

    .line 47
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/progressing/style/CubeGrid$GridItem;-><init>(Lcom/tamsiree/rxui/view/progressing/style/CubeGrid;)V

    return-void
.end method


# virtual methods
.method public onCreateAnimation()Landroid/animation/ValueAnimator;
    .locals 4

    const/4 v0, 0x4

    .line 50
    new-array v1, v0, [F

    fill-array-data v1, :array_0

    .line 51
    new-instance v2, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;

    invoke-direct {v2, p0}, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;-><init>(Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;)V

    new-array v0, v0, [F

    fill-array-data v0, :array_1

    .line 52
    invoke-virtual {v2, v1, v0}, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;->scale([F[F)Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;

    move-result-object v0

    const-wide/16 v2, 0x514

    .line 53
    invoke-virtual {v0, v2, v3}, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;->duration(J)Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;

    move-result-object v0

    .line 54
    invoke-virtual {v0, v1}, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;->easeInOut([F)Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;

    move-result-object v0

    .line 55
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;->build()Landroid/animation/ObjectAnimator;

    move-result-object v0

    return-object v0

    nop

    :array_0
    .array-data 4
        0x0
        0x3eb33333    # 0.35f
        0x3f333333    # 0.7f
        0x3f800000    # 1.0f
    .end array-data

    :array_1
    .array-data 4
        0x3f800000    # 1.0f
        0x0
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data
.end method
