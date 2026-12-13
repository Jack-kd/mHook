.class Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$7;
.super Ljava/lang/Object;
.source "MaterialIntroActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->nextButtonBehaviour(ILio/github/dreierf/materialintroscreen/SlideFragment;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;

.field final synthetic val$fragment:Lio/github/dreierf/materialintroscreen/SlideFragment;


# direct methods
.method constructor <init>(Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;Lio/github/dreierf/materialintroscreen/SlideFragment;)V
    .locals 0

    .line 379
    iput-object p1, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$7;->this$0:Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;

    iput-object p2, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$7;->val$fragment:Lio/github/dreierf/materialintroscreen/SlideFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 382
    iget-object p1, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$7;->val$fragment:Lio/github/dreierf/materialintroscreen/SlideFragment;

    invoke-virtual {p1}, Lio/github/dreierf/materialintroscreen/SlideFragment;->canMoveFurther()Z

    move-result p1

    if-nez p1, :cond_0

    .line 383
    iget-object p1, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$7;->this$0:Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;

    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$7;->val$fragment:Lio/github/dreierf/materialintroscreen/SlideFragment;

    invoke-static {p1, v0}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->access$900(Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;Lio/github/dreierf/materialintroscreen/SlideFragment;)V

    return-void

    .line 385
    :cond_0
    iget-object p1, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$7;->this$0:Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;

    invoke-static {p1}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->access$200(Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;)Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;

    move-result-object p1

    invoke-virtual {p1}, Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;->moveToNextPage()V

    return-void
.end method
