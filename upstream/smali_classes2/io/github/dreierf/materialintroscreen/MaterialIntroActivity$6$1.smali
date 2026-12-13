.class Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$6$1;
.super Ljava/lang/Object;
.source "MaterialIntroActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$6;->pageScrolled(IF)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$6;

.field final synthetic val$position:I


# direct methods
.method constructor <init>(Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$6;I)V
    .locals 0

    .line 341
    iput-object p1, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$6$1;->this$1:Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$6;

    iput p2, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$6$1;->val$position:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 344
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$6$1;->this$1:Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$6;

    iget-object v0, v0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$6;->this$0:Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;

    invoke-static {v0}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->access$100(Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;)Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;

    move-result-object v0

    iget v1, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$6$1;->val$position:I

    invoke-virtual {v0, v1}, Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;->getItem(I)Lio/github/dreierf/materialintroscreen/SlideFragment;

    move-result-object v0

    invoke-virtual {v0}, Lio/github/dreierf/materialintroscreen/SlideFragment;->hasNeededPermissionsToGrant()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$6$1;->this$1:Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$6;

    iget-object v0, v0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$6;->this$0:Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;

    invoke-static {v0}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->access$100(Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;)Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;

    move-result-object v0

    iget v1, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$6$1;->val$position:I

    invoke-virtual {v0, v1}, Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;->getItem(I)Lio/github/dreierf/materialintroscreen/SlideFragment;

    move-result-object v0

    invoke-virtual {v0}, Lio/github/dreierf/materialintroscreen/SlideFragment;->canMoveFurther()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    return-void

    .line 345
    :cond_1
    :goto_0
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$6$1;->this$1:Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$6;

    iget-object v0, v0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$6;->this$0:Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;

    invoke-static {v0}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->access$200(Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;)Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;

    move-result-object v0

    iget v1, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$6$1;->val$position:I

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;->setCurrentItem(IZ)V

    .line 346
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$6$1;->this$1:Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$6;

    iget-object v0, v0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$6;->this$0:Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;

    invoke-static {v0}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->access$800(Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;)Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;

    move-result-object v0

    invoke-virtual {v0}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->clearJoiningFractions()V

    return-void
.end method
