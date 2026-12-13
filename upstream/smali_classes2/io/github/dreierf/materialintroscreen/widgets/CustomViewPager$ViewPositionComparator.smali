.class Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ViewPositionComparator;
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
    name = "ViewPositionComparator"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Landroid/view/View;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 3149
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Landroid/view/View;Landroid/view/View;)I
    .locals 2

    .line 3152
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$LayoutParams;

    .line 3153
    invoke-virtual {p2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    check-cast p2, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$LayoutParams;

    .line 3154
    iget-boolean v0, p1, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$LayoutParams;->isDecor:Z

    iget-boolean v1, p2, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$LayoutParams;->isDecor:Z

    if-eq v0, v1, :cond_1

    .line 3155
    iget-boolean p1, p1, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$LayoutParams;->isDecor:Z

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, -0x1

    return p1

    .line 3157
    :cond_1
    iget p1, p1, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$LayoutParams;->position:I

    iget p2, p2, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$LayoutParams;->position:I

    sub-int/2addr p1, p2

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 3149
    check-cast p1, Landroid/view/View;

    check-cast p2, Landroid/view/View;

    invoke-virtual {p0, p1, p2}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$ViewPositionComparator;->compare(Landroid/view/View;Landroid/view/View;)I

    move-result p1

    return p1
.end method
