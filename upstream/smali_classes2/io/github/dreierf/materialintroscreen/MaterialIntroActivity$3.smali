.class Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$3;
.super Ljava/lang/Object;
.source "MaterialIntroActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->setBackButtonVisible()V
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

    .line 225
    iput-object p1, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$3;->this$0:Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 228
    iget-object p1, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$3;->this$0:Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;

    invoke-static {p1}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->access$200(Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;)Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;

    move-result-object p1

    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$3;->this$0:Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;

    invoke-static {v0}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->access$200(Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;)Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;

    move-result-object v0

    invoke-virtual {v0}, Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;->getPreviousItem()I

    move-result v0

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;->setCurrentItem(IZ)V

    return-void
.end method
