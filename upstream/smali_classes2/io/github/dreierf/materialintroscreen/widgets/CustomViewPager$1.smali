.class final Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$1;
.super Ljava/lang/Object;
.source "CustomViewPager.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 153
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;)I
    .locals 0

    .line 156
    iget p1, p1, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->position:I

    iget p2, p2, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;->position:I

    sub-int/2addr p1, p2

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 153
    check-cast p1, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;

    check-cast p2, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;

    invoke-virtual {p0, p1, p2}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$1;->compare(Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ItemInfo;)I

    move-result p1

    return p1
.end method
