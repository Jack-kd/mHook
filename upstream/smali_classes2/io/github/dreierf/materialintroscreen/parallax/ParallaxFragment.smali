.class public Lio/github/dreierf/materialintroscreen/parallax/ParallaxFragment;
.super Landroidx/fragment/app/Fragment;
.source "ParallaxFragment.java"

# interfaces
.implements Lio/github/dreierf/materialintroscreen/parallax/Parallaxable;


# instance fields
.field private parallaxLayout:Lio/github/dreierf/materialintroscreen/parallax/Parallaxable;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    return-void
.end method


# virtual methods
.method public findParallaxLayout(Landroid/view/View;)Lio/github/dreierf/materialintroscreen/parallax/Parallaxable;
    .locals 3

    .line 23
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    .line 24
    invoke-interface {v0, p1}, Ljava/util/Queue;->add(Ljava/lang/Object;)Z

    .line 26
    :cond_0
    invoke-interface {v0}, Ljava/util/Queue;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_2

    .line 27
    invoke-interface {v0}, Ljava/util/Queue;->remove()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    .line 29
    instance-of v1, p1, Lio/github/dreierf/materialintroscreen/parallax/Parallaxable;

    if-eqz v1, :cond_1

    .line 30
    check-cast p1, Lio/github/dreierf/materialintroscreen/parallax/Parallaxable;

    return-object p1

    .line 31
    :cond_1
    instance-of v1, p1, Landroid/view/ViewGroup;

    if-eqz v1, :cond_0

    .line 32
    check-cast p1, Landroid/view/ViewGroup;

    .line 33
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    :goto_0
    if-ltz v1, :cond_0

    .line 34
    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Queue;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    return-object p1
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 0

    .line 19
    invoke-virtual {p0, p1}, Lio/github/dreierf/materialintroscreen/parallax/ParallaxFragment;->findParallaxLayout(Landroid/view/View;)Lio/github/dreierf/materialintroscreen/parallax/Parallaxable;

    move-result-object p1

    iput-object p1, p0, Lio/github/dreierf/materialintroscreen/parallax/ParallaxFragment;->parallaxLayout:Lio/github/dreierf/materialintroscreen/parallax/Parallaxable;

    return-void
.end method

.method public setOffset(F)V
    .locals 1

    .line 43
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/parallax/ParallaxFragment;->parallaxLayout:Lio/github/dreierf/materialintroscreen/parallax/Parallaxable;

    if-eqz v0, :cond_0

    .line 44
    invoke-interface {v0, p1}, Lio/github/dreierf/materialintroscreen/parallax/Parallaxable;->setOffset(F)V

    :cond_0
    return-void
.end method
