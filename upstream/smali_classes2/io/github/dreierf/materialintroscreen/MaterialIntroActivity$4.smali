.class Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$4;
.super Ljava/lang/Object;
.source "MaterialIntroActivity.java"

# interfaces
.implements Lio/github/dreierf/materialintroscreen/listeners/IFinishListener;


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

    .line 324
    iput-object p1, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$4;->this$0:Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public doOnFinish()V
    .locals 1

    .line 327
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$4;->this$0:Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;

    invoke-static {v0}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->access$600(Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;)V

    return-void
.end method
