.class Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$5;
.super Ljava/lang/Object;
.source "MaterialIntroActivity.java"

# interfaces
.implements Lio/github/dreierf/materialintroscreen/listeners/IPageSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->initOnPageChangeListeners()V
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

    .line 356
    iput-object p1, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$5;->this$0:Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public pageSelected(I)V
    .locals 2

    .line 359
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$5;->this$0:Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;

    invoke-static {v0}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->access$100(Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;)Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;

    move-result-object v1

    invoke-virtual {v1, p1}, Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;->getItem(I)Lio/github/dreierf/materialintroscreen/SlideFragment;

    move-result-object v1

    invoke-static {v0, p1, v1}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->access$400(Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;ILio/github/dreierf/materialintroscreen/SlideFragment;)V

    .line 361
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$5;->this$0:Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;

    invoke-static {v0}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->access$100(Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;)Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;

    move-result-object v0

    invoke-virtual {v0, p1}, Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;->shouldFinish(I)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 362
    iget-object p1, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$5;->this$0:Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;

    invoke-static {p1}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->access$600(Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;)V

    :cond_0
    return-void
.end method
