.class public Lcom/tamsiree/rxui/view/TUnReadView;
.super Landroid/widget/FrameLayout;
.source "TUnReadView.java"


# static fields
.field public static final DEFAULT_RADIUS:F = 20.0f


# instance fields
.field anchorX:F

.field anchorY:F

.field exploredImageView:Landroid/widget/ImageView;

.field isAnimStart:Z

.field isTouch:Z

.field private mHandler:Landroid/os/Handler;

.field private paint:Landroid/graphics/Paint;

.field private path:Landroid/graphics/Path;

.field radius:F

.field startX:F

.field startY:F

.field tipTextView:Landroid/widget/TextView;

.field x:F

.field y:F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 72
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/high16 p1, 0x43960000    # 300.0f

    .line 33
    iput p1, p0, Lcom/tamsiree/rxui/view/TUnReadView;->x:F

    .line 34
    iput p1, p0, Lcom/tamsiree/rxui/view/TUnReadView;->y:F

    const/high16 v0, 0x43480000    # 200.0f

    .line 36
    iput v0, p0, Lcom/tamsiree/rxui/view/TUnReadView;->anchorX:F

    .line 37
    iput p1, p0, Lcom/tamsiree/rxui/view/TUnReadView;->anchorY:F

    const/high16 p1, 0x42c80000    # 100.0f

    .line 39
    iput p1, p0, Lcom/tamsiree/rxui/view/TUnReadView;->startX:F

    .line 40
    iput p1, p0, Lcom/tamsiree/rxui/view/TUnReadView;->startY:F

    const/high16 p1, 0x41a00000    # 20.0f

    .line 42
    iput p1, p0, Lcom/tamsiree/rxui/view/TUnReadView;->radius:F

    .line 52
    new-instance p1, Lcom/tamsiree/rxui/view/TUnReadView$1;

    invoke-direct {p1, p0}, Lcom/tamsiree/rxui/view/TUnReadView$1;-><init>(Lcom/tamsiree/rxui/view/TUnReadView;)V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/TUnReadView;->mHandler:Landroid/os/Handler;

    .line 73
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/TUnReadView;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 77
    invoke-direct {p0, p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/high16 p1, 0x43960000    # 300.0f

    .line 33
    iput p1, p0, Lcom/tamsiree/rxui/view/TUnReadView;->x:F

    .line 34
    iput p1, p0, Lcom/tamsiree/rxui/view/TUnReadView;->y:F

    const/high16 p2, 0x43480000    # 200.0f

    .line 36
    iput p2, p0, Lcom/tamsiree/rxui/view/TUnReadView;->anchorX:F

    .line 37
    iput p1, p0, Lcom/tamsiree/rxui/view/TUnReadView;->anchorY:F

    const/high16 p1, 0x42c80000    # 100.0f

    .line 39
    iput p1, p0, Lcom/tamsiree/rxui/view/TUnReadView;->startX:F

    .line 40
    iput p1, p0, Lcom/tamsiree/rxui/view/TUnReadView;->startY:F

    const/high16 p1, 0x41a00000    # 20.0f

    .line 42
    iput p1, p0, Lcom/tamsiree/rxui/view/TUnReadView;->radius:F

    .line 52
    new-instance p1, Lcom/tamsiree/rxui/view/TUnReadView$1;

    invoke-direct {p1, p0}, Lcom/tamsiree/rxui/view/TUnReadView$1;-><init>(Lcom/tamsiree/rxui/view/TUnReadView;)V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/TUnReadView;->mHandler:Landroid/os/Handler;

    .line 78
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/TUnReadView;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 82
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/high16 p1, 0x43960000    # 300.0f

    .line 33
    iput p1, p0, Lcom/tamsiree/rxui/view/TUnReadView;->x:F

    .line 34
    iput p1, p0, Lcom/tamsiree/rxui/view/TUnReadView;->y:F

    const/high16 p2, 0x43480000    # 200.0f

    .line 36
    iput p2, p0, Lcom/tamsiree/rxui/view/TUnReadView;->anchorX:F

    .line 37
    iput p1, p0, Lcom/tamsiree/rxui/view/TUnReadView;->anchorY:F

    const/high16 p1, 0x42c80000    # 100.0f

    .line 39
    iput p1, p0, Lcom/tamsiree/rxui/view/TUnReadView;->startX:F

    .line 40
    iput p1, p0, Lcom/tamsiree/rxui/view/TUnReadView;->startY:F

    const/high16 p1, 0x41a00000    # 20.0f

    .line 42
    iput p1, p0, Lcom/tamsiree/rxui/view/TUnReadView;->radius:F

    .line 52
    new-instance p1, Lcom/tamsiree/rxui/view/TUnReadView$1;

    invoke-direct {p1, p0}, Lcom/tamsiree/rxui/view/TUnReadView$1;-><init>(Lcom/tamsiree/rxui/view/TUnReadView;)V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/TUnReadView;->mHandler:Landroid/os/Handler;

    .line 83
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/TUnReadView;->init()V

    return-void
.end method

.method private calculate()V
    .locals 11

    .line 128
    iget v0, p0, Lcom/tamsiree/rxui/view/TUnReadView;->y:F

    iget v1, p0, Lcom/tamsiree/rxui/view/TUnReadView;->startY:F

    sub-float/2addr v0, v1

    float-to-double v0, v0

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    iget v4, p0, Lcom/tamsiree/rxui/view/TUnReadView;->x:F

    iget v5, p0, Lcom/tamsiree/rxui/view/TUnReadView;->startX:F

    sub-float/2addr v4, v5

    float-to-double v4, v4

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v2

    add-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    double-to-float v0, v0

    neg-float v0, v0

    const/high16 v1, 0x41700000    # 15.0f

    div-float/2addr v0, v1

    const/high16 v1, 0x41a00000    # 20.0f

    add-float/2addr v0, v1

    .line 129
    iput v0, p0, Lcom/tamsiree/rxui/view/TUnReadView;->radius:F

    const/high16 v1, 0x41100000    # 9.0f

    cmpg-float v0, v0, v1

    if-gez v0, :cond_0

    const/4 v0, 0x1

    .line 132
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/TUnReadView;->isAnimStart:Z

    .line 134
    iget-object v0, p0, Lcom/tamsiree/rxui/view/TUnReadView;->exploredImageView:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 135
    iget-object v0, p0, Lcom/tamsiree/rxui/view/TUnReadView;->exploredImageView:Landroid/widget/ImageView;

    sget v1, Lcom/tamsiree/rxui/R$drawable;->tip_anim:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 136
    iget-object v0, p0, Lcom/tamsiree/rxui/view/TUnReadView;->exploredImageView:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/AnimationDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/AnimationDrawable;->stop()V

    .line 137
    iget-object v0, p0, Lcom/tamsiree/rxui/view/TUnReadView;->exploredImageView:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/AnimationDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/AnimationDrawable;->start()V

    .line 140
    iget-object v0, p0, Lcom/tamsiree/rxui/view/TUnReadView;->tipTextView:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 144
    :cond_0
    iget v0, p0, Lcom/tamsiree/rxui/view/TUnReadView;->radius:F

    float-to-double v0, v0

    iget v2, p0, Lcom/tamsiree/rxui/view/TUnReadView;->y:F

    iget v3, p0, Lcom/tamsiree/rxui/view/TUnReadView;->startY:F

    sub-float/2addr v2, v3

    iget v3, p0, Lcom/tamsiree/rxui/view/TUnReadView;->x:F

    iget v4, p0, Lcom/tamsiree/rxui/view/TUnReadView;->startX:F

    sub-float/2addr v3, v4

    div-float/2addr v2, v3

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->atan(D)D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    mul-double/2addr v0, v2

    double-to-float v0, v0

    .line 145
    iget v1, p0, Lcom/tamsiree/rxui/view/TUnReadView;->radius:F

    float-to-double v1, v1

    iget v3, p0, Lcom/tamsiree/rxui/view/TUnReadView;->y:F

    iget v4, p0, Lcom/tamsiree/rxui/view/TUnReadView;->startY:F

    sub-float/2addr v3, v4

    iget v4, p0, Lcom/tamsiree/rxui/view/TUnReadView;->x:F

    iget v5, p0, Lcom/tamsiree/rxui/view/TUnReadView;->startX:F

    sub-float/2addr v4, v5

    div-float/2addr v3, v4

    float-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Math;->atan(D)D

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Math;->cos(D)D

    move-result-wide v3

    mul-double/2addr v1, v3

    double-to-float v1, v1

    .line 147
    iget v2, p0, Lcom/tamsiree/rxui/view/TUnReadView;->startX:F

    sub-float v3, v2, v0

    .line 148
    iget v4, p0, Lcom/tamsiree/rxui/view/TUnReadView;->startY:F

    add-float v5, v4, v1

    .line 150
    iget v6, p0, Lcom/tamsiree/rxui/view/TUnReadView;->x:F

    sub-float v7, v6, v0

    .line 151
    iget v8, p0, Lcom/tamsiree/rxui/view/TUnReadView;->y:F

    add-float v9, v8, v1

    add-float/2addr v6, v0

    sub-float/2addr v8, v1

    add-float/2addr v2, v0

    sub-float/2addr v4, v1

    .line 159
    iget-object v0, p0, Lcom/tamsiree/rxui/view/TUnReadView;->path:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 160
    iget-object v0, p0, Lcom/tamsiree/rxui/view/TUnReadView;->path:Landroid/graphics/Path;

    invoke-virtual {v0, v3, v5}, Landroid/graphics/Path;->moveTo(FF)V

    .line 161
    iget-object v0, p0, Lcom/tamsiree/rxui/view/TUnReadView;->path:Landroid/graphics/Path;

    iget v1, p0, Lcom/tamsiree/rxui/view/TUnReadView;->anchorX:F

    iget v10, p0, Lcom/tamsiree/rxui/view/TUnReadView;->anchorY:F

    invoke-virtual {v0, v1, v10, v7, v9}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 162
    iget-object v0, p0, Lcom/tamsiree/rxui/view/TUnReadView;->path:Landroid/graphics/Path;

    invoke-virtual {v0, v6, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 163
    iget-object v0, p0, Lcom/tamsiree/rxui/view/TUnReadView;->path:Landroid/graphics/Path;

    iget v1, p0, Lcom/tamsiree/rxui/view/TUnReadView;->anchorX:F

    iget v6, p0, Lcom/tamsiree/rxui/view/TUnReadView;->anchorY:F

    invoke-virtual {v0, v1, v6, v2, v4}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 164
    iget-object v0, p0, Lcom/tamsiree/rxui/view/TUnReadView;->path:Landroid/graphics/Path;

    invoke-virtual {v0, v3, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 170
    iget-object v0, p0, Lcom/tamsiree/rxui/view/TUnReadView;->tipTextView:Landroid/widget/TextView;

    iget v1, p0, Lcom/tamsiree/rxui/view/TUnReadView;->x:F

    invoke-virtual {v0}, Landroid/widget/TextView;->getWidth()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    int-to-float v2, v2

    sub-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setX(F)V

    .line 171
    iget-object v0, p0, Lcom/tamsiree/rxui/view/TUnReadView;->tipTextView:Landroid/widget/TextView;

    iget v1, p0, Lcom/tamsiree/rxui/view/TUnReadView;->y:F

    invoke-virtual {v0}, Landroid/widget/TextView;->getHeight()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    int-to-float v2, v2

    sub-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setY(F)V

    return-void
.end method

.method private init()V
    .locals 4

    .line 87
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/TUnReadView;->path:Landroid/graphics/Path;

    .line 89
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/TUnReadView;->paint:Landroid/graphics/Paint;

    const/4 v1, 0x1

    .line 90
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 91
    iget-object v0, p0, Lcom/tamsiree/rxui/view/TUnReadView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL_AND_STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 92
    iget-object v0, p0, Lcom/tamsiree/rxui/view/TUnReadView;->paint:Landroid/graphics/Paint;

    const/high16 v1, 0x40000000    # 2.0f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 93
    iget-object v0, p0, Lcom/tamsiree/rxui/view/TUnReadView;->paint:Landroid/graphics/Paint;

    const/high16 v1, -0x10000

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 95
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 96
    new-instance v1, Landroid/widget/ImageView;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/TUnReadView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/tamsiree/rxui/view/TUnReadView;->exploredImageView:Landroid/widget/ImageView;

    .line 97
    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 98
    iget-object v1, p0, Lcom/tamsiree/rxui/view/TUnReadView;->exploredImageView:Landroid/widget/ImageView;

    sget v2, Lcom/tamsiree/rxui/R$drawable;->tip_anim:I

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 99
    iget-object v1, p0, Lcom/tamsiree/rxui/view/TUnReadView;->exploredImageView:Landroid/widget/ImageView;

    const/4 v2, 0x4

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 101
    new-instance v1, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/TUnReadView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/tamsiree/rxui/view/TUnReadView;->tipTextView:Landroid/widget/TextView;

    .line 102
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 103
    iget-object v0, p0, Lcom/tamsiree/rxui/view/TUnReadView;->tipTextView:Landroid/widget/TextView;

    const-string v1, "#FFFFFF"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 104
    iget-object v0, p0, Lcom/tamsiree/rxui/view/TUnReadView;->tipTextView:Landroid/widget/TextView;

    const/4 v1, 0x5

    const/4 v2, 0x0

    const/16 v3, 0x1e

    invoke-virtual {v0, v3, v1, v2, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 106
    iget-object v0, p0, Lcom/tamsiree/rxui/view/TUnReadView;->tipTextView:Landroid/widget/TextView;

    sget v1, Lcom/tamsiree/rxui/R$drawable;->skin_tips_newmessage_ninetynine:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 111
    iget-object v0, p0, Lcom/tamsiree/rxui/view/TUnReadView;->tipTextView:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/TUnReadView;->addView(Landroid/view/View;)V

    .line 112
    iget-object v0, p0, Lcom/tamsiree/rxui/view/TUnReadView;->exploredImageView:Landroid/widget/ImageView;

    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/TUnReadView;->addView(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 4

    .line 177
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/TUnReadView;->isAnimStart:Z

    const/4 v1, 0x0

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/TUnReadView;->isTouch:Z

    if-nez v0, :cond_0

    goto :goto_0

    .line 180
    :cond_0
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/TUnReadView;->calculate()V

    .line 181
    sget-object v0, Landroid/graphics/PorterDuff$Mode;->OVERLAY:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p1, v1, v0}, Landroid/graphics/Canvas;->drawColor(ILandroid/graphics/PorterDuff$Mode;)V

    .line 182
    iget-object v0, p0, Lcom/tamsiree/rxui/view/TUnReadView;->path:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/tamsiree/rxui/view/TUnReadView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 183
    iget v0, p0, Lcom/tamsiree/rxui/view/TUnReadView;->startX:F

    iget v1, p0, Lcom/tamsiree/rxui/view/TUnReadView;->startY:F

    iget v2, p0, Lcom/tamsiree/rxui/view/TUnReadView;->radius:F

    iget-object v3, p0, Lcom/tamsiree/rxui/view/TUnReadView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 184
    iget v0, p0, Lcom/tamsiree/rxui/view/TUnReadView;->x:F

    iget v1, p0, Lcom/tamsiree/rxui/view/TUnReadView;->y:F

    iget v2, p0, Lcom/tamsiree/rxui/view/TUnReadView;->radius:F

    iget-object v3, p0, Lcom/tamsiree/rxui/view/TUnReadView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto :goto_1

    .line 178
    :cond_1
    :goto_0
    sget-object v0, Landroid/graphics/PorterDuff$Mode;->OVERLAY:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p1, v1, v0}, Landroid/graphics/Canvas;->drawColor(ILandroid/graphics/PorterDuff$Mode;)V

    .line 186
    :goto_1
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->onDraw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method protected onLayout(ZIIII)V
    .locals 3

    .line 117
    iget-object v0, p0, Lcom/tamsiree/rxui/view/TUnReadView;->exploredImageView:Landroid/widget/ImageView;

    iget v1, p0, Lcom/tamsiree/rxui/view/TUnReadView;->startX:F

    invoke-virtual {v0}, Landroid/widget/ImageView;->getWidth()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    int-to-float v2, v2

    sub-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setX(F)V

    .line 118
    iget-object v0, p0, Lcom/tamsiree/rxui/view/TUnReadView;->exploredImageView:Landroid/widget/ImageView;

    iget v1, p0, Lcom/tamsiree/rxui/view/TUnReadView;->startY:F

    invoke-virtual {v0}, Landroid/widget/ImageView;->getHeight()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    int-to-float v2, v2

    sub-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setY(F)V

    .line 121
    iget-object v0, p0, Lcom/tamsiree/rxui/view/TUnReadView;->tipTextView:Landroid/widget/TextView;

    iget v1, p0, Lcom/tamsiree/rxui/view/TUnReadView;->startX:F

    invoke-virtual {v0}, Landroid/widget/TextView;->getWidth()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    int-to-float v2, v2

    sub-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setX(F)V

    .line 122
    iget-object v0, p0, Lcom/tamsiree/rxui/view/TUnReadView;->tipTextView:Landroid/widget/TextView;

    iget v1, p0, Lcom/tamsiree/rxui/view/TUnReadView;->startY:F

    invoke-virtual {v0}, Landroid/widget/TextView;->getHeight()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    int-to-float v2, v2

    sub-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setY(F)V

    .line 124
    invoke-super/range {p0 .. p5}, Landroid/widget/FrameLayout;->onLayout(ZIIII)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 5

    .line 191
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-nez v0, :cond_0

    .line 193
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 194
    new-array v2, v2, [I

    .line 198
    iget-object v4, p0, Lcom/tamsiree/rxui/view/TUnReadView;->tipTextView:Landroid/widget/TextView;

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->getDrawingRect(Landroid/graphics/Rect;)V

    .line 199
    iget-object v4, p0, Lcom/tamsiree/rxui/view/TUnReadView;->tipTextView:Landroid/widget/TextView;

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->getLocationOnScreen([I)V

    .line 202
    aget v4, v2, v1

    iput v4, v0, Landroid/graphics/Rect;->left:I

    .line 203
    aget v4, v2, v3

    iput v4, v0, Landroid/graphics/Rect;->top:I

    .line 204
    iget v4, v0, Landroid/graphics/Rect;->right:I

    aget v1, v2, v1

    add-int/2addr v4, v1

    iput v4, v0, Landroid/graphics/Rect;->right:I

    .line 205
    iget v1, v0, Landroid/graphics/Rect;->bottom:I

    aget v2, v2, v3

    add-int/2addr v1, v2

    iput v1, v0, Landroid/graphics/Rect;->bottom:I

    .line 206
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v1

    float-to-int v1, v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v2

    float-to-int v2, v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Rect;->contains(II)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 207
    iput-boolean v3, p0, Lcom/tamsiree/rxui/view/TUnReadView;->isTouch:Z

    goto :goto_0

    .line 209
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-eq v0, v3, :cond_1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v4, 0x3

    if-ne v0, v4, :cond_2

    .line 210
    :cond_1
    iput-boolean v1, p0, Lcom/tamsiree/rxui/view/TUnReadView;->isTouch:Z

    .line 214
    iget-object v0, p0, Lcom/tamsiree/rxui/view/TUnReadView;->tipTextView:Landroid/widget/TextView;

    iget v1, p0, Lcom/tamsiree/rxui/view/TUnReadView;->startX:F

    invoke-virtual {v0}, Landroid/widget/TextView;->getWidth()I

    move-result v4

    div-int/2addr v4, v2

    int-to-float v4, v4

    sub-float/2addr v1, v4

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setX(F)V

    .line 215
    iget-object v0, p0, Lcom/tamsiree/rxui/view/TUnReadView;->tipTextView:Landroid/widget/TextView;

    iget v1, p0, Lcom/tamsiree/rxui/view/TUnReadView;->startY:F

    invoke-virtual {v0}, Landroid/widget/TextView;->getHeight()I

    move-result v4

    div-int/2addr v4, v2

    int-to-float v2, v4

    sub-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setY(F)V

    .line 218
    :cond_2
    :goto_0
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/TUnReadView;->invalidate()V

    .line 219
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/TUnReadView;->isAnimStart:Z

    if-eqz v0, :cond_3

    .line 220
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 222
    :cond_3
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v1, p0, Lcom/tamsiree/rxui/view/TUnReadView;->startX:F

    add-float/2addr v0, v1

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    iput v0, p0, Lcom/tamsiree/rxui/view/TUnReadView;->anchorX:F

    .line 223
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iget v2, p0, Lcom/tamsiree/rxui/view/TUnReadView;->startY:F

    add-float/2addr v0, v2

    div-float/2addr v0, v1

    iput v0, p0, Lcom/tamsiree/rxui/view/TUnReadView;->anchorY:F

    .line 224
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/TUnReadView;->x:F

    .line 225
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, p0, Lcom/tamsiree/rxui/view/TUnReadView;->y:F

    return v3
.end method

.method public setNewText()V
    .locals 2

    .line 245
    iget-object v0, p0, Lcom/tamsiree/rxui/view/TUnReadView;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    return-void
.end method

.method public setText(Ljava/lang/CharSequence;)V
    .locals 1

    .line 235
    new-instance v0, Landroid/os/Message;

    invoke-direct {v0}, Landroid/os/Message;-><init>()V

    .line 236
    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    const/4 p1, 0x1

    .line 237
    iput p1, v0, Landroid/os/Message;->what:I

    .line 238
    iget-object p1, p0, Lcom/tamsiree/rxui/view/TUnReadView;->mHandler:Landroid/os/Handler;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method
