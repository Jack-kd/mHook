.class public Lcom/tamsiree/rxui/view/progressing/SpinKitView;
.super Landroid/widget/ProgressBar;
.source "SpinKitView.java"


# instance fields
.field private mColor:I

.field private mSprite:Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;

.field private mStyle:Lcom/tamsiree/rxui/view/progressing/Style;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 26
    invoke-direct {p0, p1, v0}, Lcom/tamsiree/rxui/view/progressing/SpinKitView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 30
    sget v0, Lcom/tamsiree/rxui/R$attr;->SpinKitViewStyle:I

    invoke-direct {p0, p1, p2, v0}, Lcom/tamsiree/rxui/view/progressing/SpinKitView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 1

    .line 34
    sget v0, Lcom/tamsiree/rxui/R$style;->SpinKitView:I

    invoke-direct {p0, p1, p2, p3, v0}, Lcom/tamsiree/rxui/view/progressing/SpinKitView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 1

    .line 39
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    .line 40
    sget-object v0, Lcom/tamsiree/rxui/R$styleable;->SpinKitView:[I

    invoke-virtual {p1, p2, v0, p3, p4}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 42
    invoke-static {}, Lcom/tamsiree/rxui/view/progressing/Style;->values()[Lcom/tamsiree/rxui/view/progressing/Style;

    move-result-object p2

    sget p3, Lcom/tamsiree/rxui/R$styleable;->SpinKitView_SpinKit_Style:I

    const/4 p4, 0x0

    invoke-virtual {p1, p3, p4}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p3

    aget-object p2, p2, p3

    iput-object p2, p0, Lcom/tamsiree/rxui/view/progressing/SpinKitView;->mStyle:Lcom/tamsiree/rxui/view/progressing/Style;

    .line 43
    sget p2, Lcom/tamsiree/rxui/R$styleable;->SpinKitView_SpinKit_Color:I

    const/4 p3, -0x1

    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/progressing/SpinKitView;->mColor:I

    .line 44
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 45
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/progressing/SpinKitView;->init()V

    const/4 p1, 0x1

    .line 46
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/progressing/SpinKitView;->setIndeterminate(Z)V

    return-void
.end method

.method private init()V
    .locals 1

    .line 50
    iget-object v0, p0, Lcom/tamsiree/rxui/view/progressing/SpinKitView;->mStyle:Lcom/tamsiree/rxui/view/progressing/Style;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/progressing/SpriteFactory;->create(Lcom/tamsiree/rxui/view/progressing/Style;)Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;

    move-result-object v0

    .line 51
    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/progressing/SpinKitView;->setIndeterminateDrawable(Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;)V

    return-void
.end method


# virtual methods
.method public getColor()I
    .locals 1

    .line 63
    iget v0, p0, Lcom/tamsiree/rxui/view/progressing/SpinKitView;->mColor:I

    return v0
.end method

.method public bridge synthetic getIndeterminateDrawable()Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 19
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/progressing/SpinKitView;->getIndeterminateDrawable()Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;

    move-result-object v0

    return-object v0
.end method

.method public getIndeterminateDrawable()Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;
    .locals 1

    .line 72
    iget-object v0, p0, Lcom/tamsiree/rxui/view/progressing/SpinKitView;->mSprite:Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;

    return-object v0
.end method

.method public onScreenStateChanged(I)V
    .locals 0

    .line 107
    invoke-super {p0, p1}, Landroid/widget/ProgressBar;->onScreenStateChanged(I)V

    if-nez p1, :cond_0

    .line 109
    iget-object p1, p0, Lcom/tamsiree/rxui/view/progressing/SpinKitView;->mSprite:Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;

    if-eqz p1, :cond_0

    .line 110
    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;->stop()V

    :cond_0
    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .locals 0

    .line 97
    invoke-super {p0, p1}, Landroid/widget/ProgressBar;->onWindowFocusChanged(Z)V

    if-eqz p1, :cond_0

    .line 99
    iget-object p1, p0, Lcom/tamsiree/rxui/view/progressing/SpinKitView;->mSprite:Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/progressing/SpinKitView;->getVisibility()I

    move-result p1

    if-nez p1, :cond_0

    .line 100
    iget-object p1, p0, Lcom/tamsiree/rxui/view/progressing/SpinKitView;->mSprite:Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;->start()V

    :cond_0
    return-void
.end method

.method public setColor(I)V
    .locals 0

    .line 67
    iput p1, p0, Lcom/tamsiree/rxui/view/progressing/SpinKitView;->mColor:I

    return-void
.end method

.method public setIndeterminateDrawable(Landroid/graphics/drawable/Drawable;)V
    .locals 1

    .line 56
    instance-of v0, p1, Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;

    if-eqz v0, :cond_0

    .line 59
    check-cast p1, Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/progressing/SpinKitView;->setIndeterminateDrawable(Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;)V

    return-void

    .line 57
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "this d must be instanceof Sprite"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setIndeterminateDrawable(Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;)V
    .locals 3

    .line 76
    invoke-super {p0, p1}, Landroid/widget/ProgressBar;->setIndeterminateDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 77
    iput-object p1, p0, Lcom/tamsiree/rxui/view/progressing/SpinKitView;->mSprite:Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;

    .line 78
    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;->getColor()I

    move-result p1

    if-nez p1, :cond_0

    .line 79
    iget-object p1, p0, Lcom/tamsiree/rxui/view/progressing/SpinKitView;->mSprite:Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;

    iget v0, p0, Lcom/tamsiree/rxui/view/progressing/SpinKitView;->mColor:I

    invoke-virtual {p1, v0}, Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;->setColor(I)V

    .line 81
    :cond_0
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/progressing/SpinKitView;->getWidth()I

    move-result p1

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/progressing/SpinKitView;->getHeight()I

    move-result v0

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/progressing/SpinKitView;->getWidth()I

    move-result v1

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/progressing/SpinKitView;->getHeight()I

    move-result v2

    invoke-virtual {p0, p1, v0, v1, v2}, Lcom/tamsiree/rxui/view/progressing/SpinKitView;->onSizeChanged(IIII)V

    .line 82
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/progressing/SpinKitView;->getVisibility()I

    move-result p1

    if-nez p1, :cond_1

    .line 83
    iget-object p1, p0, Lcom/tamsiree/rxui/view/progressing/SpinKitView;->mSprite:Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;->start()V

    :cond_1
    return-void
.end method

.method public unscheduleDrawable(Landroid/graphics/drawable/Drawable;)V
    .locals 1

    .line 89
    invoke-super {p0, p1}, Landroid/widget/ProgressBar;->unscheduleDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 90
    instance-of v0, p1, Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;

    if-eqz v0, :cond_0

    .line 91
    check-cast p1, Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;->stop()V

    :cond_0
    return-void
.end method
