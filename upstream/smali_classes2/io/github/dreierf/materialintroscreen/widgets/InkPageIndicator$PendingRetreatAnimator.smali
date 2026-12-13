.class public Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRetreatAnimator;
.super Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingStartAnimator;
.source "InkPageIndicator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "PendingRetreatAnimator"
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;


# direct methods
.method constructor <init>(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;IIILio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$StartPredicate;)V
    .locals 7

    .line 620
    iput-object p1, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRetreatAnimator;->this$0:Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;

    .line 621
    invoke-direct {p0, p1, p5}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingStartAnimator;-><init>(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$StartPredicate;)V

    .line 622
    invoke-static {p1}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->access$800(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;)J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRetreatAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 623
    invoke-static {p1}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->access$900(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;)Landroid/view/animation/Interpolator;

    move-result-object p5

    invoke-virtual {p0, p5}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRetreatAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    if-le p3, p2, :cond_0

    .line 628
    invoke-static {p1}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->access$1000(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;)[F

    move-result-object p5

    aget p5, p5, p2

    invoke-static {p1}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->access$400(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;)F

    move-result v0

    invoke-static {p5, v0}, Ljava/lang/Math;->min(FF)F

    move-result p5

    invoke-static {p1}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->access$1100(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;)F

    move-result v0

    goto :goto_0

    .line 629
    :cond_0
    invoke-static {p1}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->access$1000(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;)[F

    move-result-object p5

    aget p5, p5, p3

    invoke-static {p1}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->access$1100(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;)F

    move-result v0

    :goto_0
    sub-float/2addr p5, v0

    move v4, p5

    if-le p3, p2, :cond_1

    .line 630
    invoke-static {p1}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->access$1000(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;)[F

    move-result-object p5

    aget p5, p5, p3

    invoke-static {p1}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->access$1100(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;)F

    move-result v0

    goto :goto_1

    .line 631
    :cond_1
    invoke-static {p1}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->access$1000(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;)[F

    move-result-object p5

    aget p5, p5, p3

    invoke-static {p1}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->access$1100(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;)F

    move-result v0

    :goto_1
    sub-float/2addr p5, v0

    if-le p3, p2, :cond_2

    .line 632
    invoke-static {p1}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->access$1000(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;)[F

    move-result-object v0

    aget v0, v0, p3

    invoke-static {p1}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->access$1100(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;)F

    move-result v1

    goto :goto_2

    .line 633
    :cond_2
    invoke-static {p1}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->access$1000(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;)[F

    move-result-object v0

    aget v0, v0, p2

    invoke-static {p1}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->access$400(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;)F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    invoke-static {p1}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->access$1100(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;)F

    move-result v1

    :goto_2
    add-float/2addr v0, v1

    move v5, v0

    if-le p3, p2, :cond_3

    .line 634
    invoke-static {p1}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->access$1000(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;)[F

    move-result-object v0

    aget p3, v0, p3

    invoke-static {p1}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->access$1100(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;)F

    move-result v0

    goto :goto_3

    .line 635
    :cond_3
    invoke-static {p1}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->access$1000(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;)[F

    move-result-object v0

    aget p3, v0, p3

    invoke-static {p1}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->access$1100(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;)F

    move-result v0

    :goto_3
    add-float/2addr p3, v0

    .line 637
    new-array v0, p4, [Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRevealAnimator;

    invoke-static {p1, v0}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->access$1202(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;[Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRevealAnimator;)[Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRevealAnimator;

    .line 641
    new-array v3, p4, [I

    cmpl-float v0, v4, p5

    const/4 v1, 0x2

    const/4 v2, 0x1

    const/4 v6, 0x0

    if-eqz v0, :cond_5

    .line 643
    new-array p3, v1, [F

    aput v4, p3, v6

    aput p5, p3, v2

    invoke-virtual {p0, p3}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRetreatAnimator;->setFloatValues([F)V

    :goto_4
    if-ge v6, p4, :cond_4

    .line 645
    invoke-static {p1}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->access$1200(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;)[Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRevealAnimator;

    move-result-object p3

    new-instance p5, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRevealAnimator;

    add-int v0, p2, v6

    new-instance v1, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$RightwardStartPredicate;

    .line 646
    invoke-static {p1}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->access$1000(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;)[F

    move-result-object v2

    aget v2, v2, v0

    invoke-direct {v1, p1, v2}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$RightwardStartPredicate;-><init>(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;F)V

    invoke-direct {p5, p1, v0, v1}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRevealAnimator;-><init>(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;ILio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$StartPredicate;)V

    aput-object p5, p3, v6

    .line 647
    aput v0, v3, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_4

    .line 649
    :cond_4
    new-instance p2, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRetreatAnimator$1;

    invoke-direct {p2, p0, p1}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRetreatAnimator$1;-><init>(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRetreatAnimator;Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;)V

    invoke-virtual {p0, p2}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRetreatAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    goto :goto_6

    .line 661
    :cond_5
    new-array p5, v1, [F

    aput v5, p5, v6

    aput p3, p5, v2

    invoke-virtual {p0, p5}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRetreatAnimator;->setFloatValues([F)V

    :goto_5
    if-ge v6, p4, :cond_6

    .line 663
    invoke-static {p1}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->access$1200(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;)[Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRevealAnimator;

    move-result-object p3

    new-instance p5, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRevealAnimator;

    sub-int v0, p2, v6

    new-instance v1, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$LeftwardStartPredicate;

    .line 664
    invoke-static {p1}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->access$1000(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;)[F

    move-result-object v2

    aget v2, v2, v0

    invoke-direct {v1, p1, v2}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$LeftwardStartPredicate;-><init>(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;F)V

    invoke-direct {p5, p1, v0, v1}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRevealAnimator;-><init>(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;ILio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$StartPredicate;)V

    aput-object p5, p3, v6

    .line 665
    aput v0, v3, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_5

    .line 667
    :cond_6
    new-instance p2, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRetreatAnimator$2;

    invoke-direct {p2, p0, p1}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRetreatAnimator$2;-><init>(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRetreatAnimator;Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;)V

    invoke-virtual {p0, p2}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRetreatAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 680
    :goto_6
    new-instance v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRetreatAnimator$3;

    move-object v1, p0

    move-object v2, p1

    invoke-direct/range {v0 .. v5}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRetreatAnimator$3;-><init>(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRetreatAnimator;Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;[IFF)V

    invoke-virtual {p0, v0}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRetreatAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    return-void
.end method
