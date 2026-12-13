.class public Lcom/tamsiree/rxui/view/progressing/style/FoldingCube;
.super Lcom/tamsiree/rxui/view/progressing/sprite/SpriteContainer;
.source "FoldingCube.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tamsiree/rxui/view/progressing/style/FoldingCube$Cube;
    }
.end annotation


# instance fields
.field private wrapContent:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 17
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/progressing/sprite/SpriteContainer;-><init>()V

    const/4 v0, 0x0

    .line 19
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/progressing/style/FoldingCube;->wrapContent:Z

    return-void
.end method


# virtual methods
.method public drawChild(Landroid/graphics/Canvas;)V
    .locals 6

    .line 70
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/progressing/style/FoldingCube;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/progressing/style/FoldingCube;->clipSquare(Landroid/graphics/Rect;)Landroid/graphics/Rect;

    move-result-object v0

    const/4 v1, 0x0

    .line 71
    :goto_0
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/progressing/style/FoldingCube;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 72
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v2

    mul-int/lit8 v3, v1, 0x5a

    add-int/lit8 v3, v3, 0x2d

    int-to-float v3, v3

    .line 73
    invoke-virtual {v0}, Landroid/graphics/Rect;->centerX()I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v0}, Landroid/graphics/Rect;->centerY()I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {p1, v3, v4, v5}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 74
    invoke-virtual {p0, v1}, Lcom/tamsiree/rxui/view/progressing/style/FoldingCube;->getChildAt(I)Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;

    move-result-object v3

    .line 75
    invoke-virtual {v3, p1}, Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;->draw(Landroid/graphics/Canvas;)V

    .line 76
    invoke-virtual {p1, v2}, Landroid/graphics/Canvas;->restoreToCount(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method protected onBoundsChange(Landroid/graphics/Rect;)V
    .locals 7

    .line 35
    invoke-super {p0, p1}, Lcom/tamsiree/rxui/view/progressing/sprite/SpriteContainer;->onBoundsChange(Landroid/graphics/Rect;)V

    .line 36
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/progressing/style/FoldingCube;->clipSquare(Landroid/graphics/Rect;)Landroid/graphics/Rect;

    move-result-object p1

    .line 37
    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 38
    iget-boolean v1, p0, Lcom/tamsiree/rxui/view/progressing/style/FoldingCube;->wrapContent:Z

    if-eqz v1, :cond_0

    mul-int/2addr v0, v0

    .line 39
    div-int/lit8 v0, v0, 0x2

    int-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    double-to-int v0, v0

    .line 42
    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v1

    sub-int/2addr v1, v0

    div-int/lit8 v1, v1, 0x2

    .line 43
    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v2

    sub-int/2addr v2, v0

    div-int/lit8 v2, v2, 0x2

    .line 44
    new-instance v3, Landroid/graphics/Rect;

    iget v4, p1, Landroid/graphics/Rect;->left:I

    add-int/2addr v4, v1

    iget v5, p1, Landroid/graphics/Rect;->top:I

    add-int/2addr v5, v2

    iget v6, p1, Landroid/graphics/Rect;->right:I

    sub-int/2addr v6, v1

    iget p1, p1, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr p1, v2

    invoke-direct {v3, v4, v5, v6, p1}, Landroid/graphics/Rect;-><init>(IIII)V

    move-object p1, v3

    .line 52
    :cond_0
    iget v1, p1, Landroid/graphics/Rect;->left:I

    div-int/lit8 v0, v0, 0x2

    add-int/2addr v1, v0

    add-int/lit8 v1, v1, 0x1

    .line 53
    iget v2, p1, Landroid/graphics/Rect;->top:I

    add-int/2addr v2, v0

    add-int/lit8 v2, v2, 0x1

    const/4 v0, 0x0

    .line 54
    :goto_0
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/progressing/style/FoldingCube;->getChildCount()I

    move-result v3

    if-ge v0, v3, :cond_1

    .line 55
    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/progressing/style/FoldingCube;->getChildAt(I)Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;

    move-result-object v3

    .line 56
    iget v4, p1, Landroid/graphics/Rect;->left:I

    iget v5, p1, Landroid/graphics/Rect;->top:I

    invoke-virtual {v3, v4, v5, v1, v2}, Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;->setDrawBounds(IIII)V

    .line 62
    invoke-virtual {v3}, Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;->getDrawBounds()Landroid/graphics/Rect;

    move-result-object v4

    iget v4, v4, Landroid/graphics/Rect;->right:I

    int-to-float v4, v4

    invoke-virtual {v3, v4}, Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;->setPivotX(F)V

    .line 63
    invoke-virtual {v3}, Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;->getDrawBounds()Landroid/graphics/Rect;

    move-result-object v4

    iget v4, v4, Landroid/graphics/Rect;->bottom:I

    int-to-float v4, v4

    invoke-virtual {v3, v4}, Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;->setPivotY(F)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public onCreateChild()[Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;
    .locals 5

    const/4 v0, 0x4

    .line 24
    new-array v1, v0, [Lcom/tamsiree/rxui/view/progressing/style/FoldingCube$Cube;

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    .line 27
    new-instance v3, Lcom/tamsiree/rxui/view/progressing/style/FoldingCube$Cube;

    invoke-direct {v3, p0}, Lcom/tamsiree/rxui/view/progressing/style/FoldingCube$Cube;-><init>(Lcom/tamsiree/rxui/view/progressing/style/FoldingCube;)V

    aput-object v3, v1, v2

    mul-int/lit16 v4, v2, 0x12c

    add-int/lit16 v4, v4, -0x4b0

    .line 28
    invoke-virtual {v3, v4}, Lcom/tamsiree/rxui/view/progressing/style/FoldingCube$Cube;->setAnimationDelay(I)Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v1
.end method
