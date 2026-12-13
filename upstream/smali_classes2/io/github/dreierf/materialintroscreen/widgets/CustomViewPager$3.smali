.class Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$3;
.super Ljava/lang/Object;
.source "CustomViewPager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;


# direct methods
.method constructor <init>(Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;)V
    .locals 0

    .line 282
    iput-object p1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$3;->this$0:Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 285
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$3;->this$0:Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->access$000(Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;I)V

    .line 286
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$3;->this$0:Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;

    invoke-virtual {v0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->populate()V

    return-void
.end method
