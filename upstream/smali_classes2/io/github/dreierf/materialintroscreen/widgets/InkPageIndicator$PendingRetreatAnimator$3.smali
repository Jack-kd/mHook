.class Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRetreatAnimator$3;
.super Landroid/animation/AnimatorListenerAdapter;
.source "InkPageIndicator.java"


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

.field final synthetic val$dotsToHide:[I

.field final synthetic val$initialX1:F

.field final synthetic val$initialX2:F

.field final synthetic val$this$0:Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;


# direct methods
.method constructor <init>(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRetreatAnimator;Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;[IFF)V
    .locals 0

    .line 680
    iput-object p1, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRetreatAnimator$3;->this$1:Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRetreatAnimator;

    iput-object p2, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRetreatAnimator$3;->val$this$0:Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;

    iput-object p3, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRetreatAnimator$3;->val$dotsToHide:[I

    iput p4, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRetreatAnimator$3;->val$initialX1:F

    iput p5, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRetreatAnimator$3;->val$initialX2:F

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    .line 695
    iget-object p1, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRetreatAnimator$3;->this$1:Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRetreatAnimator;

    iget-object p1, p1, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRetreatAnimator;->this$0:Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;

    const/high16 v0, -0x40800000    # -1.0f

    invoke-static {p1, v0}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->access$1302(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;F)F

    .line 696
    iget-object p1, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRetreatAnimator$3;->this$1:Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRetreatAnimator;

    iget-object p1, p1, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRetreatAnimator;->this$0:Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;

    invoke-static {p1, v0}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->access$1402(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;F)F

    .line 697
    iget-object p1, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRetreatAnimator$3;->this$1:Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRetreatAnimator;

    iget-object p1, p1, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRetreatAnimator;->this$0:Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;

    invoke-static {p1}, Landroidx/core/view/ViewCompat;->postInvalidateOnAnimation(Landroid/view/View;)V

    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 5

    .line 683
    iget-object p1, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRetreatAnimator$3;->this$1:Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRetreatAnimator;

    iget-object p1, p1, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRetreatAnimator;->this$0:Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;

    invoke-virtual {p1}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->clearJoiningFractions()V

    .line 685
    iget-object p1, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRetreatAnimator$3;->val$dotsToHide:[I

    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    aget v2, p1, v1

    .line 686
    iget-object v3, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRetreatAnimator$3;->this$1:Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRetreatAnimator;

    iget-object v3, v3, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRetreatAnimator;->this$0:Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;

    const v4, 0x3727c5ac    # 1.0E-5f

    invoke-static {v3, v2, v4}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->access$1500(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;IF)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 688
    :cond_0
    iget-object p1, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRetreatAnimator$3;->this$1:Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRetreatAnimator;

    iget-object p1, p1, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRetreatAnimator;->this$0:Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;

    iget v0, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRetreatAnimator$3;->val$initialX1:F

    invoke-static {p1, v0}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->access$1302(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;F)F

    .line 689
    iget-object p1, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRetreatAnimator$3;->this$1:Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRetreatAnimator;

    iget-object p1, p1, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRetreatAnimator;->this$0:Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;

    iget v0, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRetreatAnimator$3;->val$initialX2:F

    invoke-static {p1, v0}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->access$1402(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;F)F

    .line 690
    iget-object p1, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRetreatAnimator$3;->this$1:Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRetreatAnimator;

    iget-object p1, p1, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRetreatAnimator;->this$0:Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;

    invoke-static {p1}, Landroidx/core/view/ViewCompat;->postInvalidateOnAnimation(Landroid/view/View;)V

    return-void
.end method
