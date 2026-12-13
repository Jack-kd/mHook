.class public final Lcom/tamsiree/rxui/animation/RxShineAnimator;
.super Landroid/animation/ValueAnimator;
.source "RxShineAnimator.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u00006\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\r\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0016\u00a2\u0006\u0002\u0010\u0002B\u001f\u0008\u0016\u0012\u0006\u0010\u0003\u001a\u00020\u0004\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u0012\u0006\u0010\u0007\u001a\u00020\u0004\u00a2\u0006\u0002\u0010\u0008J \u0010\u0019\u001a\u00020\u001a2\u0008\u0010\u001b\u001a\u0004\u0018\u00010\u001c2\u0006\u0010\u001d\u001a\u00020\u001e2\u0006\u0010\u001f\u001a\u00020\u001eR\u001a\u0010\t\u001a\u00020\u0004X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\n\u0010\u000b\"\u0004\u0008\u000c\u0010\rR\u001a\u0010\u000e\u001a\u00020\u0006X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010\"\u0004\u0008\u0011\u0010\u0012R\u001c\u0010\u0013\u001a\u0004\u0018\u00010\u0014X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0015\u0010\u0016\"\u0004\u0008\u0017\u0010\u0018\u00a8\u0006 "
    }
    d2 = {
        "Lcom/tamsiree/rxui/animation/RxShineAnimator;",
        "Landroid/animation/ValueAnimator;",
        "()V",
        "duration",
        "",
        "maxValue",
        "",
        "delay",
        "(JFJ)V",
        "ANIM_DURATION",
        "getANIM_DURATION",
        "()J",
        "setANIM_DURATION",
        "(J)V",
        "MAX_VALUE",
        "getMAX_VALUE",
        "()F",
        "setMAX_VALUE",
        "(F)V",
        "canvas",
        "Landroid/graphics/Canvas;",
        "getCanvas",
        "()Landroid/graphics/Canvas;",
        "setCanvas",
        "(Landroid/graphics/Canvas;)V",
        "startAnim",
        "",
        "rxShineView",
        "Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;",
        "centerAnimX",
        "",
        "centerAnimY",
        "RxUI_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x1,
        0x10
    }
.end annotation


# instance fields
.field private ANIM_DURATION:J

.field private MAX_VALUE:F

.field private canvas:Landroid/graphics/Canvas;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 19
    invoke-direct {p0}, Landroid/animation/ValueAnimator;-><init>()V

    const/high16 v0, 0x3fc00000    # 1.5f

    .line 14
    iput v0, p0, Lcom/tamsiree/rxui/animation/RxShineAnimator;->MAX_VALUE:F

    const-wide/16 v0, 0x5dc

    .line 15
    iput-wide v0, p0, Lcom/tamsiree/rxui/animation/RxShineAnimator;->ANIM_DURATION:J

    const/4 v0, 0x2

    .line 19
    new-array v0, v0, [F

    fill-array-data v0, :array_0

    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/animation/RxShineAnimator;->setFloatValues([F)V

    .line 20
    iget-wide v0, p0, Lcom/tamsiree/rxui/animation/RxShineAnimator;->ANIM_DURATION:J

    invoke-virtual {p0, v0, v1}, Lcom/tamsiree/rxui/animation/RxShineAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    const-wide/16 v0, 0xc8

    .line 21
    invoke-virtual {p0, v0, v1}, Lcom/tamsiree/rxui/animation/RxShineAnimator;->setStartDelay(J)V

    .line 22
    new-instance v0, Lcom/tamsiree/rxui/view/likeview/tools/ei/RxEasingInterpolator;

    sget-object v1, Lcom/tamsiree/rxui/view/likeview/tools/ei/RxEase;->QUART_OUT:Lcom/tamsiree/rxui/view/likeview/tools/ei/RxEase;

    invoke-direct {v0, v1}, Lcom/tamsiree/rxui/view/likeview/tools/ei/RxEasingInterpolator;-><init>(Lcom/tamsiree/rxui/view/likeview/tools/ei/RxEase;)V

    check-cast v0, Landroid/animation/TimeInterpolator;

    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/animation/RxShineAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    return-void

    nop

    :array_0
    .array-data 4
        0x3f800000    # 1.0f
        0x3fc00000    # 1.5f
    .end array-data
.end method

.method public constructor <init>(JFJ)V
    .locals 3

    .line 26
    invoke-direct {p0}, Landroid/animation/ValueAnimator;-><init>()V

    const/high16 v0, 0x3fc00000    # 1.5f

    .line 14
    iput v0, p0, Lcom/tamsiree/rxui/animation/RxShineAnimator;->MAX_VALUE:F

    const-wide/16 v0, 0x5dc

    .line 15
    iput-wide v0, p0, Lcom/tamsiree/rxui/animation/RxShineAnimator;->ANIM_DURATION:J

    const/4 v0, 0x2

    .line 26
    new-array v0, v0, [F

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    aput v1, v0, v2

    const/4 v1, 0x1

    aput p3, v0, v1

    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/animation/RxShineAnimator;->setFloatValues([F)V

    .line 27
    invoke-virtual {p0, p1, p2}, Lcom/tamsiree/rxui/animation/RxShineAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 28
    invoke-virtual {p0, p4, p5}, Lcom/tamsiree/rxui/animation/RxShineAnimator;->setStartDelay(J)V

    .line 29
    new-instance p1, Lcom/tamsiree/rxui/view/likeview/tools/ei/RxEasingInterpolator;

    sget-object p2, Lcom/tamsiree/rxui/view/likeview/tools/ei/RxEase;->QUART_OUT:Lcom/tamsiree/rxui/view/likeview/tools/ei/RxEase;

    invoke-direct {p1, p2}, Lcom/tamsiree/rxui/view/likeview/tools/ei/RxEasingInterpolator;-><init>(Lcom/tamsiree/rxui/view/likeview/tools/ei/RxEase;)V

    check-cast p1, Landroid/animation/TimeInterpolator;

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/animation/RxShineAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    return-void
.end method


# virtual methods
.method public final getANIM_DURATION()J
    .locals 2

    .line 15
    iget-wide v0, p0, Lcom/tamsiree/rxui/animation/RxShineAnimator;->ANIM_DURATION:J

    return-wide v0
.end method

.method public final getCanvas()Landroid/graphics/Canvas;
    .locals 1

    .line 16
    iget-object v0, p0, Lcom/tamsiree/rxui/animation/RxShineAnimator;->canvas:Landroid/graphics/Canvas;

    return-object v0
.end method

.method public final getMAX_VALUE()F
    .locals 1

    .line 14
    iget v0, p0, Lcom/tamsiree/rxui/animation/RxShineAnimator;->MAX_VALUE:F

    return v0
.end method

.method public final setANIM_DURATION(J)V
    .locals 0

    .line 15
    iput-wide p1, p0, Lcom/tamsiree/rxui/animation/RxShineAnimator;->ANIM_DURATION:J

    return-void
.end method

.method public final setCanvas(Landroid/graphics/Canvas;)V
    .locals 0

    .line 16
    iput-object p1, p0, Lcom/tamsiree/rxui/animation/RxShineAnimator;->canvas:Landroid/graphics/Canvas;

    return-void
.end method

.method public final setMAX_VALUE(F)V
    .locals 0

    .line 14
    iput p1, p0, Lcom/tamsiree/rxui/animation/RxShineAnimator;->MAX_VALUE:F

    return-void
.end method

.method public final startAnim(Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;II)V
    .locals 0

    .line 33
    invoke-virtual {p0}, Lcom/tamsiree/rxui/animation/RxShineAnimator;->start()V

    return-void
.end method
