.class Lcom/tamsiree/rxui/view/progressing/style/DoubleBounce$Bounce;
.super Lcom/tamsiree/rxui/view/progressing/sprite/CircleSprite;
.source "DoubleBounce.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tamsiree/rxui/view/progressing/style/DoubleBounce;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Bounce"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tamsiree/rxui/view/progressing/style/DoubleBounce;


# direct methods
.method constructor <init>(Lcom/tamsiree/rxui/view/progressing/style/DoubleBounce;)V
    .locals 0

    .line 31
    iput-object p1, p0, Lcom/tamsiree/rxui/view/progressing/style/DoubleBounce$Bounce;->this$0:Lcom/tamsiree/rxui/view/progressing/style/DoubleBounce;

    invoke-direct {p0}, Lcom/tamsiree/rxui/view/progressing/sprite/CircleSprite;-><init>()V

    const/16 p1, 0x99

    .line 32
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/progressing/style/DoubleBounce$Bounce;->setAlpha(I)V

    const/4 p1, 0x0

    .line 33
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/progressing/style/DoubleBounce$Bounce;->setScale(F)V

    return-void
.end method


# virtual methods
.method public onCreateAnimation()Landroid/animation/ValueAnimator;
    .locals 4

    const/4 v0, 0x3

    .line 38
    new-array v1, v0, [F

    fill-array-data v1, :array_0

    .line 39
    new-instance v2, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;

    invoke-direct {v2, p0}, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;-><init>(Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;)V

    new-array v0, v0, [F

    fill-array-data v0, :array_1

    invoke-virtual {v2, v1, v0}, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;->scale([F[F)Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;

    move-result-object v0

    const-wide/16 v2, 0x7d0

    .line 40
    invoke-virtual {v0, v2, v3}, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;->duration(J)Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;

    move-result-object v0

    .line 41
    invoke-virtual {v0, v1}, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;->easeInOut([F)Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;

    move-result-object v0

    .line 42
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

    :array_1
    .array-data 4
        0x0
        0x3f800000    # 1.0f
        0x0
    .end array-data
.end method
