.class Lcom/tamsiree/rxui/view/progressing/style/FadingCircle$Dot;
.super Lcom/tamsiree/rxui/view/progressing/sprite/CircleSprite;
.source "FadingCircle.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tamsiree/rxui/view/progressing/style/FadingCircle;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Dot"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tamsiree/rxui/view/progressing/style/FadingCircle;


# direct methods
.method constructor <init>(Lcom/tamsiree/rxui/view/progressing/style/FadingCircle;)V
    .locals 0

    .line 28
    iput-object p1, p0, Lcom/tamsiree/rxui/view/progressing/style/FadingCircle$Dot;->this$0:Lcom/tamsiree/rxui/view/progressing/style/FadingCircle;

    invoke-direct {p0}, Lcom/tamsiree/rxui/view/progressing/sprite/CircleSprite;-><init>()V

    const/4 p1, 0x0

    .line 29
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/progressing/style/FadingCircle$Dot;->setAlpha(I)V

    return-void
.end method


# virtual methods
.method public onCreateAnimation()Landroid/animation/ValueAnimator;
    .locals 4

    const/4 v0, 0x4

    .line 34
    new-array v0, v0, [F

    fill-array-data v0, :array_0

    .line 35
    new-instance v1, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;

    invoke-direct {v1, p0}, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;-><init>(Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;)V

    const/4 v2, 0x0

    const/16 v3, 0xff

    filled-new-array {v2, v2, v3, v2}, [I

    move-result-object v2

    .line 36
    invoke-virtual {v1, v0, v2}, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;->alpha([F[I)Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;

    move-result-object v1

    const-wide/16 v2, 0x4b0

    .line 37
    invoke-virtual {v1, v2, v3}, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;->duration(J)Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;

    move-result-object v1

    .line 38
    invoke-virtual {v1, v0}, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;->easeInOut([F)Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;->build()Landroid/animation/ObjectAnimator;

    move-result-object v0

    return-object v0

    nop

    :array_0
    .array-data 4
        0x0
        0x3ec7ae14    # 0.39f
        0x3ecccccd    # 0.4f
        0x3f800000    # 1.0f
    .end array-data
.end method
