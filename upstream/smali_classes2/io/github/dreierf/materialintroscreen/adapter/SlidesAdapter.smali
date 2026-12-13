.class public Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;
.super Landroidx/fragment/app/FragmentStatePagerAdapter;
.source "SlidesAdapter.java"


# instance fields
.field private fragments:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lio/github/dreierf/materialintroscreen/SlideFragment;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroidx/fragment/app/FragmentManager;)V
    .locals 0

    .line 15
    invoke-direct {p0, p1}, Landroidx/fragment/app/FragmentStatePagerAdapter;-><init>(Landroidx/fragment/app/FragmentManager;)V

    .line 12
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;->fragments:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public addItem(Lio/github/dreierf/materialintroscreen/SlideFragment;)V
    .locals 2

    .line 36
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;->fragments:Ljava/util/ArrayList;

    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;->getCount()I

    move-result v1

    invoke-virtual {v0, v1, p1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 37
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method public getCount()I
    .locals 1

    .line 32
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;->fragments:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public bridge synthetic getItem(I)Landroidx/fragment/app/Fragment;
    .locals 0

    .line 11
    invoke-virtual {p0, p1}, Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;->getItem(I)Lio/github/dreierf/materialintroscreen/SlideFragment;

    move-result-object p1

    return-object p1
.end method

.method public getItem(I)Lio/github/dreierf/materialintroscreen/SlideFragment;
    .locals 1

    .line 20
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;->fragments:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/github/dreierf/materialintroscreen/SlideFragment;

    return-object p1
.end method

.method public getLastItemPosition()I
    .locals 1

    .line 41
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;->getCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    return v0
.end method

.method public instantiateItem(Landroid/view/ViewGroup;I)Ljava/lang/Object;
    .locals 1

    .line 25
    invoke-super {p0, p1, p2}, Landroidx/fragment/app/FragmentStatePagerAdapter;->instantiateItem(Landroid/view/ViewGroup;I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/github/dreierf/materialintroscreen/SlideFragment;

    .line 26
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;->fragments:Ljava/util/ArrayList;

    invoke-virtual {v0, p2, p1}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public isLastSlide(I)Z
    .locals 2

    .line 45
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;->getCount()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    if-ne p1, v0, :cond_0

    return v1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public shouldFinish(I)Z
    .locals 1

    .line 49
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;->getCount()I

    move-result v0

    if-ne p1, v0, :cond_0

    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;->getCount()I

    move-result p1

    const/4 v0, 0x1

    sub-int/2addr p1, v0

    invoke-virtual {p0, p1}, Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;->getItem(I)Lio/github/dreierf/materialintroscreen/SlideFragment;

    move-result-object p1

    invoke-virtual {p1}, Lio/github/dreierf/materialintroscreen/SlideFragment;->canMoveFurther()Z

    move-result p1

    if-eqz p1, :cond_0

    return v0

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public shouldLockSlide(I)Z
    .locals 1

    .line 53
    invoke-virtual {p0, p1}, Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;->getItem(I)Lio/github/dreierf/materialintroscreen/SlideFragment;

    move-result-object p1

    .line 54
    invoke-virtual {p1}, Lio/github/dreierf/materialintroscreen/SlideFragment;->canMoveFurther()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Lio/github/dreierf/materialintroscreen/SlideFragment;->hasNeededPermissionsToGrant()Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    return p1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    return p1
.end method
