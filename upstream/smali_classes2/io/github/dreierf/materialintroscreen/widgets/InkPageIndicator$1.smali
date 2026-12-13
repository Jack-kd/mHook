.class Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$1;
.super Landroid/database/DataSetObserver;
.source "InkPageIndicator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->setViewPager(Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;


# direct methods
.method constructor <init>(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;)V
    .locals 0

    .line 127
    iput-object p1, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$1;->this$0:Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;

    invoke-direct {p0}, Landroid/database/DataSetObserver;-><init>()V

    return-void
.end method


# virtual methods
.method public onChanged()V
    .locals 2

    .line 130
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$1;->this$0:Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;

    invoke-static {v0}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->access$000(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;)I

    move-result v1

    invoke-static {v0, v1}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->access$100(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;I)V

    return-void
.end method
