.class final Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager$SmoothScrollRunnable;
.super Ljava/lang/Object;
.source "OverScrollViewPager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "SmoothScrollRunnable"
.end annotation


# instance fields
.field private currentPosition:I

.field private final duration:J

.field private final interpolator:Landroid/view/animation/Interpolator;

.field private final scrollFromPosition:I

.field private final scrollToPosition:I

.field private startTime:J

.field final synthetic this$0:Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager;


# direct methods
.method constructor <init>(Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager;IIJLandroid/view/animation/Interpolator;)V
    .locals 2

    .line 154
    iput-object p1, p0, Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager$SmoothScrollRunnable;->this$0:Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, -0x1

    .line 151
    iput-wide v0, p0, Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager$SmoothScrollRunnable;->startTime:J

    const/4 p1, -0x1

    .line 152
    iput p1, p0, Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager$SmoothScrollRunnable;->currentPosition:I

    .line 155
    iput p2, p0, Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager$SmoothScrollRunnable;->scrollFromPosition:I

    .line 156
    iput p3, p0, Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager$SmoothScrollRunnable;->scrollToPosition:I

    .line 157
    iput-object p6, p0, Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager$SmoothScrollRunnable;->interpolator:Landroid/view/animation/Interpolator;

    .line 158
    iput-wide p4, p0, Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager$SmoothScrollRunnable;->duration:J

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 163
    iget-wide v0, p0, Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager$SmoothScrollRunnable;->startTime:J

    const-wide/16 v2, -0x1

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    .line 164
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager$SmoothScrollRunnable;->startTime:J

    goto :goto_0

    .line 166
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager$SmoothScrollRunnable;->startTime:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x3e8

    mul-long/2addr v0, v2

    iget-wide v4, p0, Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager$SmoothScrollRunnable;->duration:J

    div-long/2addr v0, v4

    .line 167
    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    .line 169
    iget v2, p0, Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager$SmoothScrollRunnable;->scrollFromPosition:I

    iget v3, p0, Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager$SmoothScrollRunnable;->scrollToPosition:I

    sub-int/2addr v2, v3

    int-to-float v2, v2

    iget-object v3, p0, Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager$SmoothScrollRunnable;->interpolator:Landroid/view/animation/Interpolator;

    long-to-float v0, v0

    const/high16 v1, 0x447a0000    # 1000.0f

    div-float/2addr v0, v1

    .line 170
    invoke-interface {v3, v0}, Landroid/view/animation/Interpolator;->getInterpolation(F)F

    move-result v0

    mul-float/2addr v2, v0

    .line 169
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 171
    iget v1, p0, Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager$SmoothScrollRunnable;->scrollFromPosition:I

    sub-int/2addr v1, v0

    iput v1, p0, Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager$SmoothScrollRunnable;->currentPosition:I

    .line 173
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager$SmoothScrollRunnable;->this$0:Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager;

    int-to-float v1, v1

    invoke-static {v0, v1}, Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager;->access$000(Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager;F)V

    .line 176
    :goto_0
    iget v0, p0, Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager$SmoothScrollRunnable;->scrollToPosition:I

    iget v1, p0, Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager$SmoothScrollRunnable;->currentPosition:I

    if-eq v0, v1, :cond_1

    .line 177
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager$SmoothScrollRunnable;->this$0:Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager;

    invoke-static {v0, p0}, Landroidx/core/view/ViewCompat;->postOnAnimation(Landroid/view/View;Ljava/lang/Runnable;)V

    :cond_1
    return-void
.end method
