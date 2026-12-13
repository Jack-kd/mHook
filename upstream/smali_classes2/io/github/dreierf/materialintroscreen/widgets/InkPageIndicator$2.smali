.class Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$2;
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

    .line 495
    iput-object p1, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$2;->this$0:Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    .line 498
    iget-object p1, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$2;->this$0:Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;

    invoke-static {p1}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->access$200(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;)V

    .line 499
    iget-object p1, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$2;->this$0:Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->access$302(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;Z)Z

    return-void
.end method
