.class public Lcom/tamsiree/rxui/view/progressing/style/MultiplePulseRing;
.super Lcom/tamsiree/rxui/view/progressing/sprite/SpriteContainer;
.source "MultiplePulseRing.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/progressing/sprite/SpriteContainer;-><init>()V

    return-void
.end method


# virtual methods
.method public varargs onChildCreated([Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;)V
    .locals 3

    const/4 v0, 0x0

    .line 24
    :goto_0
    array-length v1, p1

    if-ge v0, v1, :cond_0

    .line 25
    aget-object v1, p1, v0

    add-int/lit8 v0, v0, 0x1

    mul-int/lit16 v2, v0, 0xc8

    invoke-virtual {v1, v2}, Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;->setAnimationDelay(I)Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;

    goto :goto_0

    :cond_0
    return-void
.end method

.method public onCreateChild()[Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;
    .locals 3

    const/4 v0, 0x3

    .line 15
    new-array v0, v0, [Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;

    new-instance v1, Lcom/tamsiree/rxui/view/progressing/style/PulseRing;

    invoke-direct {v1}, Lcom/tamsiree/rxui/view/progressing/style/PulseRing;-><init>()V

    const/4 v2, 0x0

    aput-object v1, v0, v2

    new-instance v1, Lcom/tamsiree/rxui/view/progressing/style/PulseRing;

    invoke-direct {v1}, Lcom/tamsiree/rxui/view/progressing/style/PulseRing;-><init>()V

    const/4 v2, 0x1

    aput-object v1, v0, v2

    new-instance v1, Lcom/tamsiree/rxui/view/progressing/style/PulseRing;

    invoke-direct {v1}, Lcom/tamsiree/rxui/view/progressing/style/PulseRing;-><init>()V

    const/4 v2, 0x2

    aput-object v1, v0, v2

    return-object v0
.end method
