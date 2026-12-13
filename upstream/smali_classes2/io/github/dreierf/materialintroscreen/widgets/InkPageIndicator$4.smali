.class Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$4;
.super Landroid/animation/AnimatorListenerAdapter;
.source "InkPageIndicator.java"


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

    .line 510
    iput-object p1, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$4;->this$0:Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    .line 518
    iget-object p1, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$4;->this$0:Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->access$602(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;Z)Z

    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 1

    .line 513
    iget-object p1, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$4;->this$0:Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->access$602(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;Z)Z

    return-void
.end method
