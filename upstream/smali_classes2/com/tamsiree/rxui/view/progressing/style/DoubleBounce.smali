.class public Lcom/tamsiree/rxui/view/progressing/style/DoubleBounce;
.super Lcom/tamsiree/rxui/view/progressing/sprite/SpriteContainer;
.source "DoubleBounce.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tamsiree/rxui/view/progressing/style/DoubleBounce$Bounce;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/progressing/sprite/SpriteContainer;-><init>()V

    return-void
.end method


# virtual methods
.method public varargs onChildCreated([Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;)V
    .locals 1

    .line 25
    invoke-super {p0, p1}, Lcom/tamsiree/rxui/view/progressing/sprite/SpriteContainer;->onChildCreated([Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;)V

    const/4 v0, 0x1

    .line 26
    aget-object p1, p1, v0

    const/16 v0, -0x3e8

    invoke-virtual {p1, v0}, Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;->setAnimationDelay(I)Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;

    return-void
.end method

.method public onCreateChild()[Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;
    .locals 3

    const/4 v0, 0x2

    .line 18
    new-array v0, v0, [Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;

    new-instance v1, Lcom/tamsiree/rxui/view/progressing/style/DoubleBounce$Bounce;

    invoke-direct {v1, p0}, Lcom/tamsiree/rxui/view/progressing/style/DoubleBounce$Bounce;-><init>(Lcom/tamsiree/rxui/view/progressing/style/DoubleBounce;)V

    const/4 v2, 0x0

    aput-object v1, v0, v2

    new-instance v1, Lcom/tamsiree/rxui/view/progressing/style/DoubleBounce$Bounce;

    invoke-direct {v1, p0}, Lcom/tamsiree/rxui/view/progressing/style/DoubleBounce$Bounce;-><init>(Lcom/tamsiree/rxui/view/progressing/style/DoubleBounce;)V

    const/4 v2, 0x1

    aput-object v1, v0, v2

    return-object v0
.end method
