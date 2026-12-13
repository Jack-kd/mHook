.class public abstract Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;
.super Ljava/lang/Object;
.source "WheelScroller.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller$ScrollingListener;
    }
.end annotation


# static fields
.field public static final MIN_DELTA_FOR_SCROLLING:I = 0x1

.field private static final SCROLLING_DURATION:I = 0x190


# instance fields
.field private final MESSAGE_JUSTIFY:I

.field private final MESSAGE_SCROLL:I

.field private animationHandler:Landroid/os/Handler;

.field private context:Landroid/content/Context;

.field private gestureDetector:Landroid/view/GestureDetector;

.field private isScrollingPerformed:Z

.field private lastScrollPosition:I

.field private lastTouchedPosition:F

.field private listener:Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller$ScrollingListener;

.field protected scroller:Landroid/widget/Scroller;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller$ScrollingListener;)V
    .locals 3

    .line 84
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 188
    iput v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;->MESSAGE_SCROLL:I

    const/4 v1, 0x1

    .line 189
    iput v1, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;->MESSAGE_JUSTIFY:I

    .line 210
    new-instance v1, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller$2;

    invoke-direct {v1, p0}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller$2;-><init>(Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;)V

    iput-object v1, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;->animationHandler:Landroid/os/Handler;

    .line 85
    new-instance v1, Landroid/view/GestureDetector;

    new-instance v2, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller$1;

    invoke-direct {v2, p0}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller$1;-><init>(Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;)V

    invoke-direct {v1, p1, v2}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v1, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;->gestureDetector:Landroid/view/GestureDetector;

    .line 104
    invoke-virtual {v1, v0}, Landroid/view/GestureDetector;->setIsLongpressEnabled(Z)V

    .line 106
    new-instance v0, Landroid/widget/Scroller;

    invoke-direct {v0, p1}, Landroid/widget/Scroller;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;->scroller:Landroid/widget/Scroller;

    .line 108
    iput-object p2, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;->listener:Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller$ScrollingListener;

    .line 109
    iput-object p1, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;->context:Landroid/content/Context;

    return-void
.end method

.method static synthetic access$000(Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;)I
    .locals 0

    .line 17
    iget p0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;->lastScrollPosition:I

    return p0
.end method

.method static synthetic access$002(Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;I)I
    .locals 0

    .line 17
    iput p1, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;->lastScrollPosition:I

    return p1
.end method

.method static synthetic access$100(Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;I)V
    .locals 0

    .line 17
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;->setNextMessage(I)V

    return-void
.end method

.method static synthetic access$200(Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;)Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller$ScrollingListener;
    .locals 0

    .line 17
    iget-object p0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;->listener:Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller$ScrollingListener;

    return-object p0
.end method

.method static synthetic access$300(Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;)Landroid/os/Handler;
    .locals 0

    .line 17
    iget-object p0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;->animationHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$400(Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;)V
    .locals 0

    .line 17
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;->justify()V

    return-void
.end method

.method private clearMessages()V
    .locals 2

    .line 205
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;->animationHandler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 206
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;->animationHandler:Landroid/os/Handler;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    return-void
.end method

.method private justify()V
    .locals 1

    .line 241
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;->listener:Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller$ScrollingListener;

    invoke-interface {v0}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller$ScrollingListener;->onJustify()V

    const/4 v0, 0x1

    .line 242
    invoke-direct {p0, v0}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;->setNextMessage(I)V

    return-void
.end method

.method private setNextMessage(I)V
    .locals 1

    .line 197
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;->clearMessages()V

    .line 198
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;->animationHandler:Landroid/os/Handler;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    return-void
.end method

.method private startScrolling()V
    .locals 1

    .line 249
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;->isScrollingPerformed:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 250
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;->isScrollingPerformed:Z

    .line 251
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;->listener:Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller$ScrollingListener;

    invoke-interface {v0}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller$ScrollingListener;->onStarted()V

    :cond_0
    return-void
.end method


# virtual methods
.method protected finishScrolling()V
    .locals 1

    .line 259
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;->isScrollingPerformed:Z

    if-eqz v0, :cond_0

    .line 260
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;->listener:Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller$ScrollingListener;

    invoke-interface {v0}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller$ScrollingListener;->onFinished()V

    const/4 v0, 0x0

    .line 261
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;->isScrollingPerformed:Z

    :cond_0
    return-void
.end method

.method protected abstract getCurrentScrollerPosition()I
.end method

.method protected abstract getFinalScrollerPosition()I
.end method

.method protected abstract getMotionEventPosition(Landroid/view/MotionEvent;)F
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 3

    .line 150
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_2

    if-eq v0, v1, :cond_1

    const/4 v2, 0x2

    if-eq v0, v2, :cond_0

    goto :goto_0

    .line 168
    :cond_0
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;->getMotionEventPosition(Landroid/view/MotionEvent;)F

    move-result v0

    iget v2, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;->lastTouchedPosition:F

    sub-float/2addr v0, v2

    float-to-int v0, v0

    if-eqz v0, :cond_3

    .line 170
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;->startScrolling()V

    .line 171
    iget-object v2, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;->listener:Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller$ScrollingListener;

    invoke-interface {v2, v0}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller$ScrollingListener;->onScroll(I)V

    .line 172
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;->getMotionEventPosition(Landroid/view/MotionEvent;)F

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;->lastTouchedPosition:F

    goto :goto_0

    .line 160
    :cond_1
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;->scroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->isFinished()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 161
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;->listener:Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller$ScrollingListener;

    invoke-interface {v0}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller$ScrollingListener;->onTouchUp()V

    goto :goto_0

    .line 153
    :cond_2
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;->getMotionEventPosition(Landroid/view/MotionEvent;)F

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;->lastTouchedPosition:F

    .line 154
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;->scroller:Landroid/widget/Scroller;

    invoke-virtual {v0, v1}, Landroid/widget/Scroller;->forceFinished(Z)V

    .line 155
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;->clearMessages()V

    .line 156
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;->listener:Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller$ScrollingListener;

    invoke-interface {v0}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller$ScrollingListener;->onTouch()V

    .line 179
    :cond_3
    :goto_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;->gestureDetector:Landroid/view/GestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    if-nez v0, :cond_4

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    if-ne p1, v1, :cond_4

    .line 180
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;->justify()V

    :cond_4
    return v1
.end method

.method public scroll(II)V
    .locals 2

    .line 129
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;->scroller:Landroid/widget/Scroller;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/Scroller;->forceFinished(Z)V

    const/4 v0, 0x0

    .line 130
    iput v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;->lastScrollPosition:I

    if-eqz p2, :cond_0

    goto :goto_0

    :cond_0
    const/16 p2, 0x190

    .line 131
    :goto_0
    invoke-virtual {p0, p1, p2}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;->scrollerStartScroll(II)V

    .line 132
    invoke-direct {p0, v0}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;->setNextMessage(I)V

    .line 133
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;->startScrolling()V

    return-void
.end method

.method protected abstract scrollerFling(III)V
.end method

.method protected abstract scrollerStartScroll(II)V
.end method

.method public setInterpolator(Landroid/view/animation/Interpolator;)V
    .locals 2

    .line 118
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;->scroller:Landroid/widget/Scroller;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/Scroller;->forceFinished(Z)V

    .line 119
    new-instance v0, Landroid/widget/Scroller;

    iget-object v1, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;->context:Landroid/content/Context;

    invoke-direct {v0, v1, p1}, Landroid/widget/Scroller;-><init>(Landroid/content/Context;Landroid/view/animation/Interpolator;)V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;->scroller:Landroid/widget/Scroller;

    return-void
.end method

.method public stopScrolling()V
    .locals 2

    .line 140
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;->scroller:Landroid/widget/Scroller;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/Scroller;->forceFinished(Z)V

    return-void
.end method
