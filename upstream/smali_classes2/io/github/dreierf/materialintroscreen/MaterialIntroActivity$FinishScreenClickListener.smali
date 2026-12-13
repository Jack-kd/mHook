.class Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$FinishScreenClickListener;
.super Ljava/lang/Object;
.source "MaterialIntroActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "FinishScreenClickListener"
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;


# direct methods
.method private constructor <init>(Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;)V
    .locals 0

    .line 466
    iput-object p1, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$FinishScreenClickListener;->this$0:Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$1;)V
    .locals 0

    .line 466
    invoke-direct {p0, p1}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$FinishScreenClickListener;-><init>(Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 469
    iget-object p1, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$FinishScreenClickListener;->this$0:Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;

    invoke-static {p1}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->access$100(Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;)Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;

    move-result-object p1

    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$FinishScreenClickListener;->this$0:Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;

    invoke-static {v0}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->access$100(Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;)Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;->getLastItemPosition()I

    move-result v0

    invoke-virtual {p1, v0}, Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;->getItem(I)Lio/github/dreierf/materialintroscreen/SlideFragment;

    move-result-object p1

    .line 470
    invoke-virtual {p1}, Lio/github/dreierf/materialintroscreen/SlideFragment;->canMoveFurther()Z

    move-result v0

    if-nez v0, :cond_0

    .line 471
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$FinishScreenClickListener;->this$0:Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;

    invoke-static {v0, p1}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->access$900(Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;Lio/github/dreierf/materialintroscreen/SlideFragment;)V

    return-void

    .line 473
    :cond_0
    iget-object p1, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$FinishScreenClickListener;->this$0:Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;

    invoke-static {p1}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->access$600(Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;)V

    return-void
.end method
