.class Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$3;
.super Ljava/lang/Object;
.source "InkPageIndicator.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->createMoveSelectedAnimator(FIII)Landroid/animation/ValueAnimator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;


# direct methods
.method constructor <init>(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;)V
    .locals 0

    .line 502
    iput-object p1, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$3;->this$0:Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 1

    .line 505
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$3;->this$0:Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-static {v0, p1}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->access$402(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;F)F

    .line 506
    iget-object p1, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$3;->this$0:Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;

    invoke-static {p1}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->access$500(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;)Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRetreatAnimator;

    move-result-object p1

    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$3;->this$0:Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;

    invoke-static {v0}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->access$400(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;)F

    move-result v0

    invoke-virtual {p1, v0}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRetreatAnimator;->startIfNecessary(F)V

    .line 507
    iget-object p1, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$3;->this$0:Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;

    invoke-static {p1}, Landroidx/core/view/ViewCompat;->postInvalidateOnAnimation(Landroid/view/View;)V

    return-void
.end method
