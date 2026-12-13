.class public abstract Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingStartAnimator;
.super Landroid/animation/ValueAnimator;
.source "InkPageIndicator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401
    name = "PendingStartAnimator"
.end annotation


# instance fields
.field hasStarted:Z

.field predicate:Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$StartPredicate;

.field final synthetic this$0:Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;


# direct methods
.method constructor <init>(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$StartPredicate;)V
    .locals 0

    .line 605
    iput-object p1, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingStartAnimator;->this$0:Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;

    .line 606
    invoke-direct {p0}, Landroid/animation/ValueAnimator;-><init>()V

    .line 607
    iput-object p2, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingStartAnimator;->predicate:Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$StartPredicate;

    const/4 p1, 0x0

    .line 608
    iput-boolean p1, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingStartAnimator;->hasStarted:Z

    return-void
.end method


# virtual methods
.method startIfNecessary(F)V
    .locals 1

    .line 612
    iget-boolean v0, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingStartAnimator;->hasStarted:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingStartAnimator;->predicate:Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$StartPredicate;

    invoke-virtual {v0, p1}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$StartPredicate;->shouldStart(F)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 613
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingStartAnimator;->start()V

    const/4 p1, 0x1

    .line 614
    iput-boolean p1, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingStartAnimator;->hasStarted:Z

    :cond_0
    return-void
.end method
