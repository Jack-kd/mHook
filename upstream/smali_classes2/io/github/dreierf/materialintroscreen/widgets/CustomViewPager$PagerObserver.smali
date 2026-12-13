.class Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$PagerObserver;
.super Landroid/database/DataSetObserver;
.source "CustomViewPager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "PagerObserver"
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;


# direct methods
.method private constructor <init>(Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;)V
    .locals 0

    .line 3086
    iput-object p1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$PagerObserver;->this$0:Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;

    invoke-direct {p0}, Landroid/database/DataSetObserver;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$1;)V
    .locals 0

    .line 3086
    invoke-direct {p0, p1}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$PagerObserver;-><init>(Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;)V

    return-void
.end method


# virtual methods
.method public onChanged()V
    .locals 1

    .line 3089
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$PagerObserver;->this$0:Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;

    invoke-virtual {v0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->dataSetChanged()V

    return-void
.end method

.method public onInvalidated()V
    .locals 1

    .line 3093
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$PagerObserver;->this$0:Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;

    invoke-virtual {v0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->dataSetChanged()V

    return-void
.end method
