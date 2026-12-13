.class Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRevealAnimator$2;
.super Landroid/animation/AnimatorListenerAdapter;
.source "InkPageIndicator.java"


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

    .line 719
    iput-object p1, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRevealAnimator$2;->this$1:Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRevealAnimator;

    iput-object p2, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRevealAnimator$2;->val$this$0:Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 2

    .line 722
    iget-object p1, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRevealAnimator$2;->this$1:Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRevealAnimator;

    iget-object p1, p1, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRevealAnimator;->this$0:Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;

    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRevealAnimator$2;->this$1:Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRevealAnimator;

    invoke-static {v0}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRevealAnimator;->access$1600(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRevealAnimator;)I

    move-result v0

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->access$1500(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;IF)V

    .line 723
    iget-object p1, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRevealAnimator$2;->this$1:Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRevealAnimator;

    iget-object p1, p1, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRevealAnimator;->this$0:Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;

    invoke-static {p1}, Landroidx/core/view/ViewCompat;->postInvalidateOnAnimation(Landroid/view/View;)V

    return-void
.end method
