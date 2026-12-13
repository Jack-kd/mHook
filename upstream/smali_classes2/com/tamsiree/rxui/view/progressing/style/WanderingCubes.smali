.class public Lcom/tamsiree/rxui/view/progressing/style/WanderingCubes;
.super Lcom/tamsiree/rxui/view/progressing/sprite/SpriteContainer;
.source "WanderingCubes.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tamsiree/rxui/view/progressing/style/WanderingCubes$Cube;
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
.method protected onBoundsChange(Landroid/graphics/Rect;)V
    .locals 7

    .line 32
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/progressing/style/WanderingCubes;->clipSquare(Landroid/graphics/Rect;)Landroid/graphics/Rect;

    move-result-object p1

    .line 33
    invoke-super {p0, p1}, Lcom/tamsiree/rxui/view/progressing/sprite/SpriteContainer;->onBoundsChange(Landroid/graphics/Rect;)V

    const/4 v0, 0x0

    .line 34
    :goto_0
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/progressing/style/WanderingCubes;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 35
    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/progressing/style/WanderingCubes;->getChildAt(I)Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;

    move-result-object v1

    .line 36
    iget v2, p1, Landroid/graphics/Rect;->left:I

    iget v3, p1, Landroid/graphics/Rect;->top:I

    iget v4, p1, Landroid/graphics/Rect;->left:I

    .line 39
    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v5

    div-int/lit8 v5, v5, 0x4

    add-int/2addr v4, v5

    iget v5, p1, Landroid/graphics/Rect;->top:I

    .line 40
    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v6

    div-int/lit8 v6, v6, 0x4

    add-int/2addr v5, v6

    .line 36
    invoke-virtual {v1, v2, v3, v4, v5}, Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;->setDrawBounds(IIII)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public varargs onChildCreated([Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;)V
    .locals 1

    .line 26
    invoke-super {p0, p1}, Lcom/tamsiree/rxui/view/progressing/sprite/SpriteContainer;->onChildCreated([Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;)V

    const/4 v0, 0x1

    .line 27
    aget-object p1, p1, v0

    const/16 v0, -0x384

    invoke-virtual {p1, v0}, Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;->setAnimationDelay(I)Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;

    return-void
.end method

.method public onCreateChild()[Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;
    .locals 4

    const/4 v0, 0x2

    .line 18
    new-array v0, v0, [Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;

    new-instance v1, Lcom/tamsiree/rxui/view/progressing/style/WanderingCubes$Cube;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/tamsiree/rxui/view/progressing/style/WanderingCubes$Cube;-><init>(Lcom/tamsiree/rxui/view/progressing/style/WanderingCubes;Lcom/tamsiree/rxui/view/progressing/style/WanderingCubes$1;)V

    const/4 v3, 0x0

    aput-object v1, v0, v3

    new-instance v1, Lcom/tamsiree/rxui/view/progressing/style/WanderingCubes$Cube;

    invoke-direct {v1, p0, v2}, Lcom/tamsiree/rxui/view/progressing/style/WanderingCubes$Cube;-><init>(Lcom/tamsiree/rxui/view/progressing/style/WanderingCubes;Lcom/tamsiree/rxui/view/progressing/style/WanderingCubes$1;)V

    const/4 v2, 0x1

    aput-object v1, v0, v2

    return-object v0
.end method
