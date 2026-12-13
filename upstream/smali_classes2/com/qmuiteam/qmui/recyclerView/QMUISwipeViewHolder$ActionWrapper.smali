.class Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;
.super Ljava/lang/Object;
.source "QMUISwipeViewHolder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "ActionWrapper"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper$Callback;
    }
.end annotation


# static fields
.field static MAX_SWIPE_MOVE_DURATION:I = 0xfa

.field static SWIPE_DELETE_AFTER:I = 0x3

.field static SWIPE_DELETE_ANIMATING_TO_AFTER:I = 0x1

.field static SWIPE_DELETE_ANIMATING_TO_BEFORE:I = 0x2

.field static SWIPE_DELETE_BEFORE:I


# instance fields
.field final action:Lcom/qmuiteam/qmui/recyclerView/QMUISwipeAction;

.field private animStartLeft:F

.field private animStartTop:F

.field private animator:Landroid/animation/ValueAnimator;

.field final callback:Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper$Callback;

.field private currentAnimationProgress:F

.field height:F

.field initLeft:F

.field initTop:F

.field private lastLeft:F

.field private lastTop:F

.field left:F

.field private listener:Landroid/animation/ValueAnimator$AnimatorUpdateListener;

.field measureHeight:F

.field measureWidth:F

.field swipeDeleteMode:Z

.field private swipeDeleteState:I

.field targetLeft:F

.field targetTop:F

.field top:F

.field width:F


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Lcom/qmuiteam/qmui/recyclerView/QMUISwipeAction;Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper$Callback;)V
    .locals 1

    .line 256
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 243
    iput-boolean v0, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->swipeDeleteMode:Z

    .line 244
    sget v0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->SWIPE_DELETE_BEFORE:I

    iput v0, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->swipeDeleteState:I

    const/4 v0, 0x0

    .line 245
    iput v0, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->currentAnimationProgress:F

    .line 247
    new-instance v0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper$1;

    invoke-direct {v0, p0}, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper$1;-><init>(Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;)V

    iput-object v0, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->listener:Landroid/animation/ValueAnimator$AnimatorUpdateListener;

    const/high16 v0, -0x40800000    # -1.0f

    .line 254
    iput v0, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->lastLeft:F

    iput v0, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->lastTop:F

    iput v0, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->animStartLeft:F

    iput v0, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->animStartTop:F

    .line 257
    iput-object p1, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->action:Lcom/qmuiteam/qmui/recyclerView/QMUISwipeAction;

    .line 258
    iput-object p2, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->callback:Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper$Callback;

    return-void
.end method

.method static synthetic access$002(Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;F)F
    .locals 0

    .line 223
    iput p1, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->currentAnimationProgress:F

    return p1
.end method

.method private getAnchorDrawLeft(I)F
    .locals 2

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 364
    iget v0, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->left:F

    iget v1, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->targetLeft:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_1

    .line 365
    invoke-direct {p0, p1}, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->getFollowDrawLeft(I)F

    move-result p1

    return p1

    :cond_0
    const/4 v0, 0x2

    if-ne p1, v0, :cond_1

    .line 368
    iget v0, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->left:F

    iget v1, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->targetLeft:F

    cmpg-float v0, v0, v1

    if-gez v0, :cond_1

    .line 369
    invoke-direct {p0, p1}, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->getFollowDrawLeft(I)F

    move-result p1

    return p1

    .line 372
    :cond_1
    iget p1, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->targetLeft:F

    iget v0, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->measureWidth:F

    iget-object v1, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->action:Lcom/qmuiteam/qmui/recyclerView/QMUISwipeAction;

    iget v1, v1, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeAction;->contentWidth:F

    sub-float/2addr v0, v1

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    add-float/2addr p1, v0

    return p1
.end method

.method private getAnchorDrawTop(I)F
    .locals 2

    const/4 v0, 0x3

    if-ne p1, v0, :cond_0

    .line 377
    iget v0, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->top:F

    iget v1, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->targetTop:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_1

    .line 378
    invoke-direct {p0, p1}, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->getFollowDrawTop(I)F

    move-result p1

    return p1

    :cond_0
    const/4 v0, 0x4

    if-ne p1, v0, :cond_1

    .line 381
    iget v0, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->top:F

    iget v1, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->targetTop:F

    cmpg-float v0, v0, v1

    if-gez v0, :cond_1

    .line 382
    invoke-direct {p0, p1}, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->getFollowDrawTop(I)F

    move-result p1

    return p1

    .line 385
    :cond_1
    iget p1, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->targetTop:F

    iget v0, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->measureHeight:F

    iget-object v1, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->action:Lcom/qmuiteam/qmui/recyclerView/QMUISwipeAction;

    iget v1, v1, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeAction;->contentHeight:F

    sub-float/2addr v0, v1

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    add-float/2addr p1, v0

    return p1
.end method

.method private getFollowDrawLeft(I)F
    .locals 3

    .line 389
    iget v0, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->measureWidth:F

    iget-object v1, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->action:Lcom/qmuiteam/qmui/recyclerView/QMUISwipeAction;

    iget v1, v1, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeAction;->contentWidth:F

    sub-float/2addr v0, v1

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    const/4 v2, 0x1

    if-ne p1, v2, :cond_0

    .line 391
    iget p1, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->left:F

    :goto_0
    add-float/2addr p1, v0

    return p1

    :cond_0
    const/4 v2, 0x2

    if-ne p1, v2, :cond_1

    .line 393
    iget p1, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->left:F

    iget v1, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->width:F

    add-float/2addr p1, v1

    iget v1, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->measureWidth:F

    sub-float/2addr p1, v1

    goto :goto_0

    .line 395
    :cond_1
    iget p1, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->left:F

    iget v0, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->width:F

    iget-object v2, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->action:Lcom/qmuiteam/qmui/recyclerView/QMUISwipeAction;

    iget v2, v2, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeAction;->contentWidth:F

    sub-float/2addr v0, v2

    div-float/2addr v0, v1

    goto :goto_0
.end method

.method private getFollowDrawTop(I)F
    .locals 3

    .line 399
    iget v0, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->measureHeight:F

    iget-object v1, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->action:Lcom/qmuiteam/qmui/recyclerView/QMUISwipeAction;

    iget v1, v1, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeAction;->contentHeight:F

    sub-float/2addr v0, v1

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    const/4 v2, 0x3

    if-ne p1, v2, :cond_0

    .line 401
    iget p1, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->top:F

    :goto_0
    add-float/2addr p1, v0

    return p1

    :cond_0
    const/4 v2, 0x4

    if-ne p1, v2, :cond_1

    .line 403
    iget p1, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->top:F

    iget v1, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->height:F

    add-float/2addr p1, v1

    iget v1, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->measureHeight:F

    sub-float/2addr p1, v1

    goto :goto_0

    .line 405
    :cond_1
    iget p1, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->top:F

    iget v0, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->height:F

    iget-object v2, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->action:Lcom/qmuiteam/qmui/recyclerView/QMUISwipeAction;

    iget v2, v2, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeAction;->contentHeight:F

    sub-float/2addr v0, v2

    div-float/2addr v0, v1

    goto :goto_0
.end method

.method private isVer(I)Z
    .locals 1

    const/4 v0, 0x4

    if-eq p1, v0, :cond_1

    const/4 v0, 0x3

    if-ne p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    return p1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    return p1
.end method

.method private startAnimator(FFFFI)V
    .locals 2

    .line 342
    iget-object v0, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->animator:Landroid/animation/ValueAnimator;

    invoke-static {v0}, Lcom/qmuiteam/qmui/util/QMUIViewHelper;->clearValueAnimator(Landroid/animation/Animator;)V

    .line 343
    invoke-direct {p0, p5}, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->isVer(I)Z

    move-result v0

    const/4 v1, 0x2

    if-eqz v0, :cond_0

    .line 344
    new-array v0, v1, [F

    fill-array-data v0, :array_0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->animator:Landroid/animation/ValueAnimator;

    .line 345
    iput p2, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->animStartTop:F

    goto :goto_0

    .line 347
    :cond_0
    new-array v0, v1, [F

    fill-array-data v0, :array_1

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->animator:Landroid/animation/ValueAnimator;

    .line 348
    iput p1, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->animStartLeft:F

    .line 350
    :goto_0
    invoke-direct {p0, p5}, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->isVer(I)Z

    move-result p5

    if-eqz p5, :cond_1

    sub-float/2addr p4, p2

    invoke-static {p4}, Ljava/lang/Math;->abs(F)F

    move-result p1

    goto :goto_1

    :cond_1
    sub-float/2addr p3, p1

    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result p1

    .line 351
    :goto_1
    sget p2, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->MAX_SWIPE_MOVE_DURATION:I

    iget-object p3, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->action:Lcom/qmuiteam/qmui/recyclerView/QMUISwipeAction;

    iget p3, p3, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeAction;->mSwipePxPerMS:I

    int-to-float p3, p3

    div-float/2addr p1, p3

    float-to-int p1, p1

    invoke-static {p2, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 352
    iget-object p2, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->animator:Landroid/animation/ValueAnimator;

    int-to-long p3, p1

    invoke-virtual {p2, p3, p4}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 353
    iget-object p1, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->animator:Landroid/animation/ValueAnimator;

    iget-object p2, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->action:Lcom/qmuiteam/qmui/recyclerView/QMUISwipeAction;

    iget-object p2, p2, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeAction;->mSwipeMoveInterpolator:Landroid/animation/TimeInterpolator;

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 354
    iget-object p1, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->animator:Landroid/animation/ValueAnimator;

    iget-object p2, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->listener:Landroid/animation/ValueAnimator$AnimatorUpdateListener;

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 355
    iget-object p1, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->animator:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method


# virtual methods
.method draw(Landroid/graphics/Canvas;ZI)V
    .locals 11

    .line 266
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 267
    iget v2, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->left:F

    iget v3, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->top:F

    invoke-virtual {p1, v2, v3}, Landroid/graphics/Canvas;->translate(FF)V

    .line 268
    iget-object v2, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->action:Lcom/qmuiteam/qmui/recyclerView/QMUISwipeAction;

    iget-object v2, v2, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeAction;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 269
    iget-object v2, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->action:Lcom/qmuiteam/qmui/recyclerView/QMUISwipeAction;

    iget-object v2, v2, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeAction;->paint:Landroid/graphics/Paint;

    iget-object v3, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->action:Lcom/qmuiteam/qmui/recyclerView/QMUISwipeAction;

    iget v3, v3, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeAction;->mBackgroundColor:I

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 270
    iget v4, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->width:F

    iget v5, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->height:F

    iget-object v2, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->action:Lcom/qmuiteam/qmui/recyclerView/QMUISwipeAction;

    iget-object v6, v2, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeAction;->paint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 271
    iget-boolean v1, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->swipeDeleteMode:Z

    if-nez v1, :cond_0

    .line 272
    iget v1, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->width:F

    iget-object v2, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->action:Lcom/qmuiteam/qmui/recyclerView/QMUISwipeAction;

    iget v2, v2, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeAction;->contentWidth:F

    sub-float/2addr v1, v2

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    iget v3, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->height:F

    iget-object v4, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->action:Lcom/qmuiteam/qmui/recyclerView/QMUISwipeAction;

    iget v4, v4, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeAction;->contentHeight:F

    sub-float/2addr v3, v4

    div-float/2addr v3, v2

    invoke-virtual {p1, v1, v3}, Landroid/graphics/Canvas;->translate(FF)V

    goto/16 :goto_4

    .line 274
    :cond_0
    invoke-direct {p0, p3}, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->getAnchorDrawLeft(I)F

    move-result v3

    .line 275
    invoke-direct {p0, p3}, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->getAnchorDrawTop(I)F

    move-result v4

    .line 276
    invoke-direct {p0, p3}, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->getFollowDrawLeft(I)F

    move-result v1

    .line 277
    invoke-direct {p0, p3}, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->getFollowDrawTop(I)F

    move-result v2

    const/high16 v5, 0x3f800000    # 1.0f

    if-nez p2, :cond_5

    .line 280
    iget v8, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->swipeDeleteState:I

    sget v9, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->SWIPE_DELETE_BEFORE:I

    if-ne v8, v9, :cond_1

    move v1, v3

    move v2, v4

    goto/16 :goto_1

    .line 283
    :cond_1
    sget v9, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->SWIPE_DELETE_AFTER:I

    if-ne v8, v9, :cond_2

    .line 284
    sget v5, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->SWIPE_DELETE_ANIMATING_TO_BEFORE:I

    iput v5, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->swipeDeleteState:I

    move-object v0, p0

    move v5, p3

    .line 287
    invoke-direct/range {v0 .. v5}, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->startAnimator(FFFFI)V

    goto/16 :goto_1

    :cond_2
    move v1, v3

    move v2, v4

    .line 288
    sget v3, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->SWIPE_DELETE_ANIMATING_TO_AFTER:I

    if-ne v8, v3, :cond_3

    .line 289
    sget v3, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->SWIPE_DELETE_ANIMATING_TO_BEFORE:I

    iput v3, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->swipeDeleteState:I

    move v3, v1

    .line 290
    iget v1, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->lastLeft:F

    move v4, v2

    .line 291
    iget v2, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->lastTop:F

    move-object v0, p0

    move v5, p3

    .line 292
    invoke-direct/range {v0 .. v5}, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->startAnimator(FFFFI)V

    goto :goto_1

    .line 294
    :cond_3
    invoke-direct {p0, p3}, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->isVer(I)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 296
    iget v3, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->animStartTop:F

    sub-float v4, v2, v3

    iget v2, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->currentAnimationProgress:F

    mul-float/2addr v4, v2

    add-float/2addr v4, v3

    move v3, v1

    goto :goto_0

    .line 298
    :cond_4
    iget v3, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->animStartLeft:F

    sub-float/2addr v1, v3

    iget v4, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->currentAnimationProgress:F

    mul-float/2addr v1, v4

    add-float/2addr v3, v1

    move v4, v2

    .line 301
    :goto_0
    iget v1, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->currentAnimationProgress:F

    cmpl-float v1, v1, v5

    if-ltz v1, :cond_a

    .line 302
    sget v1, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->SWIPE_DELETE_BEFORE:I

    iput v1, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->swipeDeleteState:I

    goto :goto_3

    :cond_5
    move v10, v3

    move v3, v1

    move v1, v10

    move v10, v4

    move v4, v2

    move v2, v10

    .line 306
    iget v8, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->swipeDeleteState:I

    sget v9, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->SWIPE_DELETE_AFTER:I

    if-ne v8, v9, :cond_6

    goto :goto_3

    .line 309
    :cond_6
    sget v9, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->SWIPE_DELETE_ANIMATING_TO_BEFORE:I

    if-ne v8, v9, :cond_7

    .line 310
    sget v1, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->SWIPE_DELETE_ANIMATING_TO_AFTER:I

    iput v1, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->swipeDeleteState:I

    .line 311
    iget v1, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->lastLeft:F

    .line 312
    iget v2, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->lastTop:F

    move-object v0, p0

    move v5, p3

    .line 313
    invoke-direct/range {v0 .. v5}, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->startAnimator(FFFFI)V

    goto :goto_1

    .line 314
    :cond_7
    sget v7, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->SWIPE_DELETE_BEFORE:I

    if-ne v8, v7, :cond_8

    .line 315
    sget v5, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->SWIPE_DELETE_ANIMATING_TO_AFTER:I

    iput v5, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->swipeDeleteState:I

    move-object v0, p0

    move v5, p3

    .line 318
    invoke-direct/range {v0 .. v5}, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->startAnimator(FFFFI)V

    :goto_1
    move v3, v1

    move v4, v2

    goto :goto_3

    .line 320
    :cond_8
    invoke-direct {p0, p3}, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->isVer(I)Z

    move-result v1

    if-eqz v1, :cond_9

    .line 322
    iget v1, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->animStartTop:F

    sub-float v2, v4, v1

    iget v4, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->currentAnimationProgress:F

    mul-float/2addr v2, v4

    add-float/2addr v1, v2

    move v4, v1

    goto :goto_2

    .line 324
    :cond_9
    iget v1, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->animStartLeft:F

    sub-float v2, v3, v1

    iget v3, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->currentAnimationProgress:F

    mul-float/2addr v2, v3

    add-float/2addr v1, v2

    move v3, v1

    .line 327
    :goto_2
    iget v1, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->currentAnimationProgress:F

    cmpl-float v1, v1, v5

    if-ltz v1, :cond_a

    .line 328
    sget v1, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->SWIPE_DELETE_AFTER:I

    iput v1, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->swipeDeleteState:I

    .line 332
    :cond_a
    :goto_3
    iget v1, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->left:F

    sub-float v1, v3, v1

    iget v2, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->top:F

    sub-float v2, v4, v2

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 333
    iput v3, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->lastLeft:F

    .line 334
    iput v4, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->lastTop:F

    .line 336
    :goto_4
    iget-object v1, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->action:Lcom/qmuiteam/qmui/recyclerView/QMUISwipeAction;

    iget-object v1, v1, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeAction;->paint:Landroid/graphics/Paint;

    iget-object v2, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->action:Lcom/qmuiteam/qmui/recyclerView/QMUISwipeAction;

    iget v2, v2, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeAction;->mTextColor:I

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 337
    iget-object v1, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->action:Lcom/qmuiteam/qmui/recyclerView/QMUISwipeAction;

    invoke-virtual {v1, p1}, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeAction;->draw(Landroid/graphics/Canvas;)V

    .line 338
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method hitTest(FF)Z
    .locals 2

    .line 262
    iget v0, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->left:F

    cmpl-float v1, p1, v0

    if-lez v1, :cond_0

    iget v1, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->width:F

    add-float/2addr v0, v1

    cmpg-float p1, p1, v0

    if-gez p1, :cond_0

    iget p1, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->top:F

    cmpl-float v0, p2, p1

    if-lez v0, :cond_0

    iget v0, p0, Lcom/qmuiteam/qmui/recyclerView/QMUISwipeViewHolder$ActionWrapper;->height:F

    add-float/2addr p1, v0

    cmpg-float p1, p2, p1

    if-gez p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method
