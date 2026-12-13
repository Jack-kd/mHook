.class Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$1;
.super Ljava/lang/Object;
.source "MaterialIntroActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;


# direct methods
.method constructor <init>(Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;)V
    .locals 0

    .line 108
    iput-object p1, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$1;->this$0:Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 111
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$1;->this$0:Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;

    invoke-static {v0}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->access$100(Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;)Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;->getCount()I

    move-result v0

    if-nez v0, :cond_0

    .line 112
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$1;->this$0:Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;

    invoke-virtual {v0}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->finish()V

    return-void

    .line 114
    :cond_0
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$1;->this$0:Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;

    invoke-static {v0}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->access$200(Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;)Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;

    move-result-object v0

    invoke-virtual {v0}, Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;->getCurrentItem()I

    move-result v0

    .line 115
    iget-object v1, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$1;->this$0:Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;

    invoke-static {v1}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->access$300(Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;)Lio/github/dreierf/materialintroscreen/listeners/MessageButtonBehaviourOnPageSelected;

    move-result-object v1

    invoke-virtual {v1, v0}, Lio/github/dreierf/materialintroscreen/listeners/MessageButtonBehaviourOnPageSelected;->pageSelected(I)V

    .line 116
    iget-object v1, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$1;->this$0:Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;

    invoke-static {v1}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->access$100(Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;)Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;

    move-result-object v2

    invoke-virtual {v2, v0}, Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;->getItem(I)Lio/github/dreierf/materialintroscreen/SlideFragment;

    move-result-object v2

    invoke-static {v1, v0, v2}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->access$400(Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;ILio/github/dreierf/materialintroscreen/SlideFragment;)V

    return-void
.end method
