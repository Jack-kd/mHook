.class public final Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;
.super Ljava/lang/Object;
.source "TouchUtils.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nTouchUtils.kt\nKotlin\n*S Kotlin\n*F\n+ 1 TouchUtils.kt\ncom/lzf/easyfloat/widget/appfloat/TouchUtils\n*L\n1#1,260:1\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000`\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0006\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\u0003\n\u0002\u0010\u0015\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\u0008\u0000\u0018\u00002\u00020\u0001B\u0015\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0002\u0010\u0006J\u0018\u0010\u001e\u001a\u00020\u001f2\u0006\u0010 \u001a\u00020!2\u0006\u0010\"\u001a\u00020#H\u0002J \u0010$\u001a\u00020\u001f2\u0006\u0010\"\u001a\u00020#2\u0006\u0010 \u001a\u00020!2\u0006\u0010%\u001a\u00020&H\u0002J\u0010\u0010\'\u001a\u00020\u00082\u0006\u0010\"\u001a\u00020#H\u0002J&\u0010(\u001a\u00020\u001f2\u0006\u0010\"\u001a\u00020#2\u0006\u0010)\u001a\u00020*2\u0006\u0010%\u001a\u00020&2\u0006\u0010 \u001a\u00020!R\u000e\u0010\u0007\u001a\u00020\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\nR\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u000e\u0010\r\u001a\u00020\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u000fX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u0011X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\u0011X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0014\u001a\u00020\u0015X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0016\u001a\u00020\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0017\u001a\u00020\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0018\u001a\u00020\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0019\u001a\u00020\u001aX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001b\u001a\u00020\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001c\u001a\u00020\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001d\u001a\u00020\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006+"
    }
    d2 = {
        "Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;",
        "",
        "context",
        "Landroid/content/Context;",
        "config",
        "Lcom/lzf/easyfloat/data/FloatConfig;",
        "(Landroid/content/Context;Lcom/lzf/easyfloat/data/FloatConfig;)V",
        "bottomDistance",
        "",
        "getConfig",
        "()Lcom/lzf/easyfloat/data/FloatConfig;",
        "getContext",
        "()Landroid/content/Context;",
        "emptyHeight",
        "hasStatusBar",
        "",
        "lastX",
        "",
        "lastY",
        "leftDistance",
        "location",
        "",
        "minX",
        "minY",
        "parentHeight",
        "parentRect",
        "Landroid/graphics/Rect;",
        "parentWidth",
        "rightDistance",
        "topDistance",
        "initDistanceValue",
        "",
        "params",
        "Landroid/view/WindowManager$LayoutParams;",
        "view",
        "Landroid/view/View;",
        "sideAnim",
        "windowManager",
        "Landroid/view/WindowManager;",
        "statusBarHeight",
        "updateFloat",
        "event",
        "Landroid/view/MotionEvent;",
        "easyfloat_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x1,
        0xf
    }
.end annotation


# instance fields
.field private bottomDistance:I

.field private final config:Lcom/lzf/easyfloat/data/FloatConfig;

.field private final context:Landroid/content/Context;

.field private emptyHeight:I

.field private hasStatusBar:Z

.field private lastX:F

.field private lastY:F

.field private leftDistance:I

.field private final location:[I

.field private minX:I

.field private minY:I

.field private parentHeight:I

.field private parentRect:Landroid/graphics/Rect;

.field private parentWidth:I

.field private rightDistance:I

.field private topDistance:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/lzf/easyfloat/data/FloatConfig;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "config"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->context:Landroid/content/Context;

    iput-object p2, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->config:Lcom/lzf/easyfloat/data/FloatConfig;

    .line 24
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->parentRect:Landroid/graphics/Rect;

    const/4 p1, 0x2

    .line 39
    new-array p1, p1, [I

    iput-object p1, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->location:[I

    const/4 p1, 0x1

    .line 43
    iput-boolean p1, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->hasStatusBar:Z

    return-void
.end method

.method private final initDistanceValue(Landroid/view/WindowManager$LayoutParams;Landroid/view/View;)V
    .locals 3

    .line 247
    iget v0, p1, Landroid/view/WindowManager$LayoutParams;->x:I

    iput v0, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->leftDistance:I

    .line 248
    iget v1, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->parentWidth:I

    invoke-virtual {p2}, Landroid/view/View;->getRight()I

    move-result v2

    add-int/2addr v0, v2

    sub-int/2addr v1, v0

    iput v1, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->rightDistance:I

    .line 249
    iget p1, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    iput p1, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->topDistance:I

    .line 250
    iget-boolean v0, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->hasStatusBar:Z

    if-eqz v0, :cond_0

    .line 251
    iget p1, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->parentHeight:I

    invoke-direct {p0, p2}, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->statusBarHeight(Landroid/view/View;)I

    move-result v0

    sub-int/2addr p1, v0

    iget v0, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->topDistance:I

    sub-int/2addr p1, v0

    invoke-virtual {p2}, Landroid/view/View;->getHeight()I

    move-result p2

    sub-int/2addr p1, p2

    goto :goto_0

    .line 252
    :cond_0
    iget v0, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->parentHeight:I

    sub-int/2addr v0, p1

    invoke-virtual {p2}, Landroid/view/View;->getHeight()I

    move-result p1

    sub-int p1, v0, p1

    .line 250
    :goto_0
    iput p1, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->bottomDistance:I

    .line 254
    iget p1, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->leftDistance:I

    iget p2, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->rightDistance:I

    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    iput p1, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->minX:I

    .line 255
    iget p1, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->topDistance:I

    iget p2, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->bottomDistance:I

    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    iput p1, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->minY:I

    return-void
.end method

.method private final sideAnim(Landroid/view/View;Landroid/view/WindowManager$LayoutParams;Landroid/view/WindowManager;)V
    .locals 4

    .line 174
    invoke-direct {p0, p2, p1}, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->initDistanceValue(Landroid/view/WindowManager$LayoutParams;Landroid/view/View;)V

    .line 176
    iget-object v0, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->config:Lcom/lzf/easyfloat/data/FloatConfig;

    invoke-virtual {v0}, Lcom/lzf/easyfloat/data/FloatConfig;->getSidePattern()Lcom/lzf/easyfloat/enums/SidePattern;

    move-result-object v0

    sget-object v1, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils$WhenMappings;->$EnumSwitchMapping$2:[I

    invoke-virtual {v0}, Lcom/lzf/easyfloat/enums/SidePattern;->ordinal()I

    move-result v0

    aget v0, v1, v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    packed-switch v0, :pswitch_data_0

    return-void

    .line 207
    :pswitch_0
    iget v0, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->minX:I

    iget v3, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->minY:I

    if-ge v0, v3, :cond_1

    .line 209
    iget v0, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->leftDistance:I

    iget v3, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->rightDistance:I

    if-ge v0, v3, :cond_0

    goto :goto_4

    :cond_0
    iget v0, p2, Landroid/view/WindowManager$LayoutParams;->x:I

    iget v2, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->rightDistance:I

    goto :goto_3

    .line 212
    :cond_1
    iget v0, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->topDistance:I

    iget v1, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->bottomDistance:I

    if-ge v0, v1, :cond_2

    move v0, v2

    goto :goto_1

    .line 213
    :cond_2
    iget-boolean v0, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->hasStatusBar:Z

    if-eqz v0, :cond_3

    iget v0, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->emptyHeight:I

    invoke-direct {p0, p1}, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->statusBarHeight(Landroid/view/View;)I

    move-result v1

    goto :goto_0

    :cond_3
    iget v0, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->emptyHeight:I

    goto :goto_1

    .line 201
    :pswitch_1
    iget v0, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->topDistance:I

    iget v1, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->bottomDistance:I

    if-ge v0, v1, :cond_4

    goto :goto_2

    .line 202
    :cond_4
    iget-boolean v0, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->hasStatusBar:Z

    if-eqz v0, :cond_5

    iget v0, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->emptyHeight:I

    invoke-direct {p0, p1}, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->statusBarHeight(Landroid/view/View;)I

    move-result v1

    goto :goto_0

    :cond_5
    iget v0, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->emptyHeight:I

    goto :goto_1

    .line 197
    :pswitch_2
    iget-boolean v0, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->hasStatusBar:Z

    if-eqz v0, :cond_6

    iget v0, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->emptyHeight:I

    invoke-direct {p0, p1}, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->statusBarHeight(Landroid/view/View;)I

    move-result v1

    :goto_0
    sub-int/2addr v0, v1

    goto :goto_1

    :cond_6
    iget v0, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->emptyHeight:I

    :goto_1
    move v1, v2

    move v2, v0

    goto :goto_4

    :goto_2
    :pswitch_3
    move v1, v2

    goto :goto_4

    .line 187
    :pswitch_4
    iget v0, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->leftDistance:I

    iget v3, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->rightDistance:I

    if-ge v0, v3, :cond_7

    goto :goto_4

    :cond_7
    iget v0, p2, Landroid/view/WindowManager$LayoutParams;->x:I

    iget v2, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->rightDistance:I

    goto :goto_3

    .line 183
    :pswitch_5
    iget v0, p2, Landroid/view/WindowManager$LayoutParams;->x:I

    iget v2, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->rightDistance:I

    :goto_3
    add-int/2addr v2, v0

    :goto_4
    :pswitch_6
    if-eqz v1, :cond_8

    .line 220
    iget v0, p2, Landroid/view/WindowManager$LayoutParams;->x:I

    goto :goto_5

    :cond_8
    iget v0, p2, Landroid/view/WindowManager$LayoutParams;->y:I

    :goto_5
    filled-new-array {v0, v2}, [I

    move-result-object v0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;

    move-result-object v0

    .line 221
    new-instance v2, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils$sideAnim$1;

    invoke-direct {v2, v1, p2, p3, p1}, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils$sideAnim$1;-><init>(ZLandroid/view/WindowManager$LayoutParams;Landroid/view/WindowManager;Landroid/view/View;)V

    check-cast v2, Landroid/animation/ValueAnimator$AnimatorUpdateListener;

    invoke-virtual {v0, v2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 225
    new-instance p2, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils$sideAnim$2;

    invoke-direct {p2, p0, p1}, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils$sideAnim$2;-><init>(Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;Landroid/view/View;)V

    check-cast p2, Landroid/animation/Animator$AnimatorListener;

    invoke-virtual {v0, p2}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 240
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private final statusBarHeight(Landroid/view/View;)I
    .locals 1

    .line 258
    sget-object v0, Lcom/lzf/easyfloat/utils/DisplayUtils;->INSTANCE:Lcom/lzf/easyfloat/utils/DisplayUtils;

    invoke-virtual {v0, p1}, Lcom/lzf/easyfloat/utils/DisplayUtils;->statusBarHeight(Landroid/view/View;)I

    move-result p1

    return p1
.end method


# virtual methods
.method public final getConfig()Lcom/lzf/easyfloat/data/FloatConfig;
    .locals 1

    .line 21
    iget-object v0, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->config:Lcom/lzf/easyfloat/data/FloatConfig;

    return-object v0
.end method

.method public final getContext()Landroid/content/Context;
    .locals 1

    .line 21
    iget-object v0, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->context:Landroid/content/Context;

    return-object v0
.end method

.method public final updateFloat(Landroid/view/View;Landroid/view/MotionEvent;Landroid/view/WindowManager;Landroid/view/WindowManager$LayoutParams;)V
    .locals 7

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "event"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "windowManager"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "params"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 54
    iget-object v0, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->config:Lcom/lzf/easyfloat/data/FloatConfig;

    invoke-virtual {v0}, Lcom/lzf/easyfloat/data/FloatConfig;->getCallbacks()Lcom/lzf/easyfloat/interfaces/OnFloatCallbacks;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-interface {v0, p1, p2}, Lcom/lzf/easyfloat/interfaces/OnFloatCallbacks;->touchEvent(Landroid/view/View;Landroid/view/MotionEvent;)V

    .line 55
    :cond_0
    iget-object v0, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->config:Lcom/lzf/easyfloat/data/FloatConfig;

    invoke-virtual {v0}, Lcom/lzf/easyfloat/data/FloatConfig;->getFloatCallbacks()Lcom/lzf/easyfloat/interfaces/FloatCallbacks;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/lzf/easyfloat/interfaces/FloatCallbacks;->getBuilder()Lcom/lzf/easyfloat/interfaces/FloatCallbacks$Builder;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/lzf/easyfloat/interfaces/FloatCallbacks$Builder;->getTouchEvent$easyfloat_release()Lkotlin/jvm/functions/Function2;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-interface {v0, p1, p2}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkotlin/Unit;

    .line 57
    :cond_1
    iget-object v0, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->config:Lcom/lzf/easyfloat/data/FloatConfig;

    invoke-virtual {v0}, Lcom/lzf/easyfloat/data/FloatConfig;->getDragEnable()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_17

    iget-object v0, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->config:Lcom/lzf/easyfloat/data/FloatConfig;

    invoke-virtual {v0}, Lcom/lzf/easyfloat/data/FloatConfig;->isAnim()Z

    move-result v0

    if-eqz v0, :cond_2

    goto/16 :goto_8

    .line 62
    :cond_2
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    and-int/lit16 v0, v0, 0xff

    const/4 v2, 0x1

    if-eqz v0, :cond_15

    if-eq v0, v2, :cond_11

    const/4 v3, 0x2

    if-eq v0, v3, :cond_3

    goto/16 :goto_7

    .line 80
    :cond_3
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    iget v4, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->lastX:F

    sub-float/2addr v0, v4

    .line 81
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v4

    iget v5, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->lastY:F

    sub-float/2addr v4, v5

    .line 83
    iget-object v5, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->config:Lcom/lzf/easyfloat/data/FloatConfig;

    invoke-virtual {v5}, Lcom/lzf/easyfloat/data/FloatConfig;->isDrag()Z

    move-result v5

    if-nez v5, :cond_4

    mul-float v5, v0, v0

    mul-float v6, v4, v4

    add-float/2addr v5, v6

    const/16 v6, 0x51

    int-to-float v6, v6

    cmpg-float v5, v5, v6

    if-gez v5, :cond_4

    goto/16 :goto_7

    .line 84
    :cond_4
    iget-object v5, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->config:Lcom/lzf/easyfloat/data/FloatConfig;

    invoke-virtual {v5, v2}, Lcom/lzf/easyfloat/data/FloatConfig;->setDrag(Z)V

    .line 86
    iget v2, p4, Landroid/view/WindowManager$LayoutParams;->x:I

    float-to-int v0, v0

    add-int/2addr v2, v0

    .line 87
    iget v0, p4, Landroid/view/WindowManager$LayoutParams;->y:I

    float-to-int v4, v4

    add-int/2addr v0, v4

    if-gez v2, :cond_5

    move v2, v1

    goto :goto_0

    .line 91
    :cond_5
    iget v4, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->parentWidth:I

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v5

    sub-int/2addr v4, v5

    if-le v2, v4, :cond_6

    iget v2, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->parentWidth:I

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v4

    sub-int/2addr v2, v4

    :cond_6
    :goto_0
    if-gez v0, :cond_7

    move v0, v1

    goto :goto_1

    .line 96
    :cond_7
    iget v4, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->emptyHeight:I

    invoke-direct {p0, p1}, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->statusBarHeight(Landroid/view/View;)I

    move-result v5

    sub-int/2addr v4, v5

    if-le v0, v4, :cond_9

    .line 98
    iget-boolean v4, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->hasStatusBar:Z

    if-eqz v4, :cond_8

    iget v0, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->emptyHeight:I

    invoke-direct {p0, p1}, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->statusBarHeight(Landroid/view/View;)I

    move-result v4

    sub-int/2addr v0, v4

    goto :goto_1

    .line 99
    :cond_8
    iget v4, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->emptyHeight:I

    if-le v0, v4, :cond_9

    move v0, v4

    .line 106
    :cond_9
    :goto_1
    iget-object v4, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->config:Lcom/lzf/easyfloat/data/FloatConfig;

    invoke-virtual {v4}, Lcom/lzf/easyfloat/data/FloatConfig;->getSidePattern()Lcom/lzf/easyfloat/enums/SidePattern;

    move-result-object v4

    sget-object v5, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v4}, Lcom/lzf/easyfloat/enums/SidePattern;->ordinal()I

    move-result v4

    aget v4, v5, v4

    packed-switch v4, :pswitch_data_0

    :goto_2
    move v1, v2

    goto/16 :goto_5

    .line 120
    :pswitch_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v3

    float-to-int v3, v3

    iput v3, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->leftDistance:I

    .line 121
    iget v3, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->parentWidth:I

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v4

    float-to-int v4, v4

    sub-int/2addr v3, v4

    iput v3, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->rightDistance:I

    .line 122
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v3

    float-to-int v3, v3

    iget-object v4, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->parentRect:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->top:I

    sub-int/2addr v3, v4

    iput v3, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->topDistance:I

    .line 123
    iget v3, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->parentHeight:I

    iget-object v4, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->parentRect:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->top:I

    add-int/2addr v3, v4

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v4

    float-to-int v4, v4

    sub-int/2addr v3, v4

    iput v3, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->bottomDistance:I

    .line 125
    iget v3, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->leftDistance:I

    iget v4, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->rightDistance:I

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    iput v3, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->minX:I

    .line 126
    iget v3, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->topDistance:I

    iget v4, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->bottomDistance:I

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    iput v3, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->minY:I

    .line 127
    iget v4, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->minX:I

    if-ge v4, v3, :cond_b

    .line 128
    iget v2, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->leftDistance:I

    if-ne v2, v4, :cond_a

    goto :goto_5

    :cond_a
    iget v1, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->parentWidth:I

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v2

    goto :goto_4

    .line 130
    :cond_b
    iget v0, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->topDistance:I

    if-ne v0, v3, :cond_c

    goto :goto_3

    :cond_c
    iget v0, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->parentHeight:I

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v1

    sub-int/2addr v0, v1

    move v1, v0

    goto :goto_3

    .line 116
    :pswitch_1
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v0

    iget-object v4, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->parentRect:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->top:I

    int-to-float v4, v4

    sub-float/2addr v0, v4

    int-to-float v3, v3

    mul-float/2addr v0, v3

    iget v3, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->parentHeight:I

    int-to-float v4, v3

    cmpl-float v0, v0, v4

    if-lez v0, :cond_d

    .line 117
    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v0

    sub-int/2addr v3, v0

    move v1, v3

    goto :goto_3

    .line 113
    :pswitch_2
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v2

    int-to-float v3, v3

    mul-float/2addr v2, v3

    iget v3, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->parentWidth:I

    int-to-float v4, v3

    cmpl-float v2, v2, v4

    if-lez v2, :cond_e

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v1

    sub-int/2addr v3, v1

    move v1, v3

    goto :goto_5

    .line 110
    :pswitch_3
    iget v0, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->parentHeight:I

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v1

    sub-int v1, v0, v1

    :cond_d
    :goto_3
    :pswitch_4
    move v0, v1

    goto/16 :goto_2

    .line 108
    :pswitch_5
    iget v1, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->parentWidth:I

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v2

    :goto_4
    sub-int/2addr v1, v2

    .line 138
    :cond_e
    :goto_5
    :pswitch_6
    iput v1, p4, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 139
    iput v0, p4, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 140
    check-cast p4, Landroid/view/ViewGroup$LayoutParams;

    invoke-interface {p3, p1, p4}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 141
    iget-object p3, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->config:Lcom/lzf/easyfloat/data/FloatConfig;

    invoke-virtual {p3}, Lcom/lzf/easyfloat/data/FloatConfig;->getCallbacks()Lcom/lzf/easyfloat/interfaces/OnFloatCallbacks;

    move-result-object p3

    if-eqz p3, :cond_f

    invoke-interface {p3, p1, p2}, Lcom/lzf/easyfloat/interfaces/OnFloatCallbacks;->drag(Landroid/view/View;Landroid/view/MotionEvent;)V

    .line 142
    :cond_f
    iget-object p3, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->config:Lcom/lzf/easyfloat/data/FloatConfig;

    invoke-virtual {p3}, Lcom/lzf/easyfloat/data/FloatConfig;->getFloatCallbacks()Lcom/lzf/easyfloat/interfaces/FloatCallbacks;

    move-result-object p3

    if-eqz p3, :cond_10

    invoke-virtual {p3}, Lcom/lzf/easyfloat/interfaces/FloatCallbacks;->getBuilder()Lcom/lzf/easyfloat/interfaces/FloatCallbacks$Builder;

    move-result-object p3

    if-eqz p3, :cond_10

    invoke-virtual {p3}, Lcom/lzf/easyfloat/interfaces/FloatCallbacks$Builder;->getDrag$easyfloat_release()Lkotlin/jvm/functions/Function2;

    move-result-object p3

    if-eqz p3, :cond_10

    invoke-interface {p3, p1, p2}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lkotlin/Unit;

    .line 144
    :cond_10
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    iput p1, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->lastX:F

    .line 145
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iput p1, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->lastY:F

    return-void

    .line 149
    :cond_11
    iget-object p2, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->config:Lcom/lzf/easyfloat/data/FloatConfig;

    invoke-virtual {p2}, Lcom/lzf/easyfloat/data/FloatConfig;->isDrag()Z

    move-result p2

    if-nez p2, :cond_12

    goto :goto_7

    .line 150
    :cond_12
    iget-object p2, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->config:Lcom/lzf/easyfloat/data/FloatConfig;

    invoke-virtual {p2}, Lcom/lzf/easyfloat/data/FloatConfig;->getSidePattern()Lcom/lzf/easyfloat/enums/SidePattern;

    move-result-object p2

    sget-object v0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils$WhenMappings;->$EnumSwitchMapping$1:[I

    invoke-virtual {p2}, Lcom/lzf/easyfloat/enums/SidePattern;->ordinal()I

    move-result p2

    aget p2, v0, p2

    packed-switch p2, :pswitch_data_1

    .line 159
    iget-object p2, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->config:Lcom/lzf/easyfloat/data/FloatConfig;

    invoke-virtual {p2}, Lcom/lzf/easyfloat/data/FloatConfig;->getCallbacks()Lcom/lzf/easyfloat/interfaces/OnFloatCallbacks;

    move-result-object p2

    if-eqz p2, :cond_13

    invoke-interface {p2, p1}, Lcom/lzf/easyfloat/interfaces/OnFloatCallbacks;->dragEnd(Landroid/view/View;)V

    goto :goto_6

    .line 157
    :pswitch_7
    invoke-direct {p0, p1, p4, p3}, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->sideAnim(Landroid/view/View;Landroid/view/WindowManager$LayoutParams;Landroid/view/WindowManager;)V

    return-void

    .line 160
    :cond_13
    :goto_6
    iget-object p2, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->config:Lcom/lzf/easyfloat/data/FloatConfig;

    invoke-virtual {p2}, Lcom/lzf/easyfloat/data/FloatConfig;->getFloatCallbacks()Lcom/lzf/easyfloat/interfaces/FloatCallbacks;

    move-result-object p2

    if-eqz p2, :cond_14

    invoke-virtual {p2}, Lcom/lzf/easyfloat/interfaces/FloatCallbacks;->getBuilder()Lcom/lzf/easyfloat/interfaces/FloatCallbacks$Builder;

    move-result-object p2

    if-eqz p2, :cond_14

    invoke-virtual {p2}, Lcom/lzf/easyfloat/interfaces/FloatCallbacks$Builder;->getDragEnd$easyfloat_release()Lkotlin/jvm/functions/Function1;

    move-result-object p2

    if-eqz p2, :cond_14

    invoke-interface {p2, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lkotlin/Unit;

    :cond_14
    :goto_7
    return-void

    .line 64
    :cond_15
    iget-object p3, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->config:Lcom/lzf/easyfloat/data/FloatConfig;

    invoke-virtual {p3, v1}, Lcom/lzf/easyfloat/data/FloatConfig;->setDrag(Z)V

    .line 66
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p3

    iput p3, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->lastX:F

    .line 67
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p2

    iput p2, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->lastY:F

    .line 69
    sget-object p2, Lcom/lzf/easyfloat/utils/DisplayUtils;->INSTANCE:Lcom/lzf/easyfloat/utils/DisplayUtils;

    iget-object p3, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->context:Landroid/content/Context;

    invoke-virtual {p2, p3}, Lcom/lzf/easyfloat/utils/DisplayUtils;->getScreenWidth(Landroid/content/Context;)I

    move-result p2

    iput p2, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->parentWidth:I

    .line 70
    iget-object p2, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->config:Lcom/lzf/easyfloat/data/FloatConfig;

    invoke-virtual {p2}, Lcom/lzf/easyfloat/data/FloatConfig;->getDisplayHeight()Lcom/lzf/easyfloat/interfaces/OnDisplayHeight;

    move-result-object p2

    iget-object p3, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->context:Landroid/content/Context;

    invoke-interface {p2, p3}, Lcom/lzf/easyfloat/interfaces/OnDisplayHeight;->getDisplayRealHeight(Landroid/content/Context;)I

    move-result p2

    iput p2, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->parentHeight:I

    .line 72
    iget-object p2, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->location:[I

    invoke-virtual {p1, p2}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 74
    iget-object p2, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->location:[I

    aget p2, p2, v2

    iget p3, p4, Landroid/view/WindowManager$LayoutParams;->y:I

    if-le p2, p3, :cond_16

    move v1, v2

    :cond_16
    iput-boolean v1, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->hasStatusBar:Z

    .line 75
    iget p2, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->parentHeight:I

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p1

    sub-int/2addr p2, p1

    iput p2, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->emptyHeight:I

    return-void

    .line 58
    :cond_17
    :goto_8
    iget-object p1, p0, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->config:Lcom/lzf/easyfloat/data/FloatConfig;

    invoke-virtual {p1, v1}, Lcom/lzf/easyfloat/data/FloatConfig;->setDrag(Z)V

    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x1
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
    .end packed-switch
.end method
