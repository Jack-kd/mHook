.class Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRevealAnimator$1;
.super Ljava/lang/Object;
.source "InkPageIndicator.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRevealAnimator;-><init>(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;ILio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$StartPredicate;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRevealAnimator;

.field final synthetic val$this$0:Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;


# direct methods
.method constructor <init>(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRevealAnimator;Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;)V
    .locals 0

    .line 712
    iput-object p1, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRevealAnimator$1;->this$1:Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRevealAnimator;

    iput-object p2, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRevealAnimator$1;->val$this$0:Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 2

    .line 715
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRevealAnimator$1;->this$1:Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRevealAnimator;

    iget-object v0, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRevealAnimator;->this$0:Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;

    iget-object v1, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRevealAnimator$1;->this$1:Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRevealAnimator;

    invoke-static {v1}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRevealAnimator;->access$1600(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRevealAnimator;)I

    move-result v1

    .line 716
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    .line 715
    invoke-static {v0, v1, p1}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->access$1500(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;IF)V

    return-void
.end method
