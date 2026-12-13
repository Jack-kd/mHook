.class public Lcom/tamsiree/rxui/view/progressing/style/Wave;
.super Lcom/tamsiree/rxui/view/progressing/sprite/SpriteContainer;
.source "Wave.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tamsiree/rxui/view/progressing/style/Wave$WaveItem;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/progressing/sprite/SpriteContainer;-><init>()V

    return-void
.end method


# virtual methods
.method protected onBoundsChange(Landroid/graphics/Rect;)V
    .locals 8

    .line 30
    invoke-super {p0, p1}, Lcom/tamsiree/rxui/view/progressing/sprite/SpriteContainer;->onBoundsChange(Landroid/graphics/Rect;)V

    .line 31
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/progressing/style/Wave;->clipSquare(Landroid/graphics/Rect;)Landroid/graphics/Rect;

    move-result-object p1

    .line 32
    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v0

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/progressing/style/Wave;->getChildCount()I

    move-result v1

    div-int/2addr v0, v1

    .line 33
    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v1

    div-int/lit8 v1, v1, 0x5

    mul-int/lit8 v1, v1, 0x3

    div-int/lit8 v1, v1, 0x5

    const/4 v2, 0x0

    .line 34
    :goto_0
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/progressing/style/Wave;->getChildCount()I

    move-result v3

    if-ge v2, v3, :cond_0

    .line 35
    invoke-virtual {p0, v2}, Lcom/tamsiree/rxui/view/progressing/style/Wave;->getChildAt(I)Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;

    move-result-object v3

    .line 36
    iget v4, p1, Landroid/graphics/Rect;->left:I

    mul-int v5, v2, v0

    add-int/2addr v4, v5

    div-int/lit8 v5, v0, 0x5

    add-int/2addr v4, v5

    add-int v5, v4, v1

    .line 38
    iget v6, p1, Landroid/graphics/Rect;->top:I

    iget v7, p1, Landroid/graphics/Rect;->bottom:I

    invoke-virtual {v3, v4, v6, v5, v7}, Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;->setDrawBounds(IIII)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public onCreateChild()[Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;
    .locals 5

    const/4 v0, 0x5

    .line 20
    new-array v1, v0, [Lcom/tamsiree/rxui/view/progressing/style/Wave$WaveItem;

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    .line 22
    new-instance v3, Lcom/tamsiree/rxui/view/progressing/style/Wave$WaveItem;

    invoke-direct {v3, p0}, Lcom/tamsiree/rxui/view/progressing/style/Wave$WaveItem;-><init>(Lcom/tamsiree/rxui/view/progressing/style/Wave;)V

    aput-object v3, v1, v2

    mul-int/lit8 v4, v2, 0x64

    add-int/lit16 v4, v4, -0x4b0

    .line 23
    invoke-virtual {v3, v4}, Lcom/tamsiree/rxui/view/progressing/style/Wave$WaveItem;->setAnimationDelay(I)Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v1
.end method
