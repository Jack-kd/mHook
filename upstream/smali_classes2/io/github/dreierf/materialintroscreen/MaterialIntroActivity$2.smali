.class Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$2;
.super Ljava/lang/Object;
.source "MaterialIntroActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->setSkipButtonVisible()V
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

    .line 203
    iput-object p1, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$2;->this$0:Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 206
    iget-object p1, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$2;->this$0:Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;

    invoke-static {p1}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->access$200(Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;)Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;

    move-result-object p1

    invoke-virtual {p1}, Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;->getCurrentItem()I

    move-result p1

    :goto_0
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$2;->this$0:Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;

    invoke-static {v0}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->access$100(Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;)Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;->getCount()I

    move-result v0

    const/4 v1, 0x1

    if-ge p1, v0, :cond_1

    .line 207
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$2;->this$0:Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;

    invoke-static {v0}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->access$100(Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;)Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;

    move-result-object v0

    invoke-virtual {v0, p1}, Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;->getItem(I)Lio/github/dreierf/materialintroscreen/SlideFragment;

    move-result-object v0

    invoke-virtual {v0}, Lio/github/dreierf/materialintroscreen/SlideFragment;->canMoveFurther()Z

    move-result v0

    if-nez v0, :cond_0

    .line 208
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$2;->this$0:Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;

    invoke-static {v0}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->access$200(Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;)Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;

    move-result-object v0

    invoke-virtual {v0, p1, v1}, Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;->setCurrentItem(IZ)V

    .line 209
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$2;->this$0:Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;

    invoke-static {v0}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->access$100(Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;)Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;

    move-result-object v1

    invoke-virtual {v1, p1}, Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;->getItem(I)Lio/github/dreierf/materialintroscreen/SlideFragment;

    move-result-object p1

    invoke-virtual {p1}, Lio/github/dreierf/materialintroscreen/SlideFragment;->cantMoveFurtherErrorMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->access$500(Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;Ljava/lang/String;)V

    return-void

    :cond_0
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 213
    :cond_1
    iget-object p1, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$2;->this$0:Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;

    invoke-static {p1}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->access$200(Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;)Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;

    move-result-object p1

    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$2;->this$0:Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;

    invoke-static {v0}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->access$100(Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;)Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;->getLastItemPosition()I

    move-result v0

    invoke-virtual {p1, v0, v1}, Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;->setCurrentItem(IZ)V

    return-void
.end method
