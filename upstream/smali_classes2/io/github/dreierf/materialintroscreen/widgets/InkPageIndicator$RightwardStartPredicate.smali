.class public Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$RightwardStartPredicate;
.super Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$StartPredicate;
.source "InkPageIndicator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "RightwardStartPredicate"
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;


# direct methods
.method constructor <init>(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;F)V
    .locals 0

    .line 740
    iput-object p1, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$RightwardStartPredicate;->this$0:Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;

    .line 741
    invoke-direct {p0, p1, p2}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$StartPredicate;-><init>(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;F)V

    return-void
.end method


# virtual methods
.method shouldStart(F)Z
    .locals 1

    .line 745
    iget v0, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$RightwardStartPredicate;->thresholdValue:F

    cmpl-float p1, p1, v0

    if-lez p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method
