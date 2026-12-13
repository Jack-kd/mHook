.class public Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRevealAnimator;
.super Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingStartAnimator;
.source "InkPageIndicator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "PendingRevealAnimator"
.end annotation


# instance fields
.field private dot:I

.field final synthetic this$0:Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;


# direct methods
.method constructor <init>(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;ILio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$StartPredicate;)V
    .locals 0

    .line 706
    iput-object p1, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRevealAnimator;->this$0:Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;

    .line 707
    invoke-direct {p0, p1, p3}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingStartAnimator;-><init>(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$StartPredicate;)V

    const/4 p3, 0x2

    .line 708
    new-array p3, p3, [F

    fill-array-data p3, :array_0

    invoke-virtual {p0, p3}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRevealAnimator;->setFloatValues([F)V

    .line 709
    iput p2, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRevealAnimator;->dot:I

    .line 710
    invoke-static {p1}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->access$800(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;)J

    move-result-wide p2

    invoke-virtual {p0, p2, p3}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRevealAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 711
    invoke-static {p1}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->access$900(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;)Landroid/view/animation/Interpolator;

    move-result-object p2

    invoke-virtual {p0, p2}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRevealAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 712
    new-instance p2, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRevealAnimator$1;

    invoke-direct {p2, p0, p1}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRevealAnimator$1;-><init>(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRevealAnimator;Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;)V

    invoke-virtual {p0, p2}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRevealAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 719
    new-instance p2, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRevealAnimator$2;

    invoke-direct {p2, p0, p1}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRevealAnimator$2;-><init>(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRevealAnimator;Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;)V

    invoke-virtual {p0, p2}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRevealAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    return-void

    nop

    :array_0
    .array-data 4
        0x3727c5ac    # 1.0E-5f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method static synthetic access$1600(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRevealAnimator;)I
    .locals 0

    .line 703
    iget p0, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRevealAnimator;->dot:I

    return p0
.end method
