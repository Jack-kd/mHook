.class Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$6;
.super Ljava/lang/Object;
.source "MaterialIntroActivity.java"

# interfaces
.implements Lio/github/dreierf/materialintroscreen/listeners/IPageScrolledListener;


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

    .line 338
    iput-object p1, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$6;->this$0:Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public pageScrolled(IF)V
    .locals 1

    .line 341
    iget-object p2, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$6;->this$0:Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;

    invoke-static {p2}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->access$200(Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;)Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;

    move-result-object p2

    new-instance v0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$6$1;

    invoke-direct {v0, p0, p1}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$6$1;-><init>(Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$6;I)V

    invoke-virtual {p2, v0}, Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
