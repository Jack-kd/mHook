.class Lio/github/dreierf/materialintroscreen/listeners/MessageButtonBehaviourOnPageSelected$1;
.super Ljava/lang/Object;
.source "MessageButtonBehaviourOnPageSelected.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/dreierf/materialintroscreen/listeners/MessageButtonBehaviourOnPageSelected;->pageSelected(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/dreierf/materialintroscreen/listeners/MessageButtonBehaviourOnPageSelected;

.field final synthetic val$slideFragment:Lio/github/dreierf/materialintroscreen/SlideFragment;


# direct methods
.method constructor <init>(Lio/github/dreierf/materialintroscreen/listeners/MessageButtonBehaviourOnPageSelected;Lio/github/dreierf/materialintroscreen/SlideFragment;)V
    .locals 0

    .line 33
    iput-object p1, p0, Lio/github/dreierf/materialintroscreen/listeners/MessageButtonBehaviourOnPageSelected$1;->this$0:Lio/github/dreierf/materialintroscreen/listeners/MessageButtonBehaviourOnPageSelected;

    iput-object p2, p0, Lio/github/dreierf/materialintroscreen/listeners/MessageButtonBehaviourOnPageSelected$1;->val$slideFragment:Lio/github/dreierf/materialintroscreen/SlideFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 36
    iget-object p1, p0, Lio/github/dreierf/materialintroscreen/listeners/MessageButtonBehaviourOnPageSelected$1;->val$slideFragment:Lio/github/dreierf/materialintroscreen/SlideFragment;

    invoke-virtual {p1}, Lio/github/dreierf/materialintroscreen/SlideFragment;->askForPermissions()V

    return-void
.end method
