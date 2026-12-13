.class Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRetreatAnimator$2;
.super Ljava/lang/Object;
.source "InkPageIndicator.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRetreatAnimator;-><init>(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;IIILio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$StartPredicate;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRetreatAnimator;

.field final synthetic val$this$0:Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;


# direct methods
.method constructor <init>(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRetreatAnimator;Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;)V
    .locals 0

    .line 667
    iput-object p1, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRetreatAnimator$2;->this$1:Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRetreatAnimator;

    iput-object p2, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRetreatAnimator$2;->val$this$0:Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 4

    .line 670
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRetreatAnimator$2;->this$1:Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRetreatAnimator;

    iget-object v0, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRetreatAnimator;->this$0:Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-static {v0, p1}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->access$1402(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;F)F

    .line 671
    iget-object p1, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRetreatAnimator$2;->this$1:Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRetreatAnimator;

    iget-object p1, p1, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRetreatAnimator;->this$0:Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;

    invoke-static {p1}, Landroidx/core/view/ViewCompat;->postInvalidateOnAnimation(Landroid/view/View;)V

    .line 673
    iget-object p1, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRetreatAnimator$2;->this$1:Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRetreatAnimator;

    iget-object p1, p1, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRetreatAnimator;->this$0:Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;

    invoke-static {p1}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->access$1200(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;)[Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRevealAnimator;

    move-result-object p1

    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    aget-object v2, p1, v1

    .line 674
    iget-object v3, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRetreatAnimator$2;->this$1:Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRetreatAnimator;

    iget-object v3, v3, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRetreatAnimator;->this$0:Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;

    invoke-static {v3}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->access$1400(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;)F

    move-result v3

    invoke-virtual {v2, v3}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRevealAnimator;->startIfNecessary(F)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method
