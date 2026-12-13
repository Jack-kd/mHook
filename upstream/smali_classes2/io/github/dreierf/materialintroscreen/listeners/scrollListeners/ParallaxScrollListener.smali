.class public Lio/github/dreierf/materialintroscreen/listeners/scrollListeners/ParallaxScrollListener;
.super Ljava/lang/Object;
.source "ParallaxScrollListener.java"

# interfaces
.implements Lio/github/dreierf/materialintroscreen/listeners/IPageScrolledListener;


# instance fields
.field private adapter:Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;


# direct methods
.method public constructor <init>(Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;)V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    iput-object p1, p0, Lio/github/dreierf/materialintroscreen/listeners/scrollListeners/ParallaxScrollListener;->adapter:Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;

    return-void
.end method

.method private getNextFragment(I)Lio/github/dreierf/materialintroscreen/SlideFragment;
    .locals 1

    .line 37
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/listeners/scrollListeners/ParallaxScrollListener;->adapter:Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;

    invoke-virtual {v0}, Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;->getLastItemPosition()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 38
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/listeners/scrollListeners/ParallaxScrollListener;->adapter:Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;

    add-int/lit8 p1, p1, 0x1

    invoke-virtual {v0, p1}, Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;->getItem(I)Lio/github/dreierf/materialintroscreen/SlideFragment;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method


# virtual methods
.method public pageScrolled(IF)V
    .locals 2

    .line 21
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/listeners/scrollListeners/ParallaxScrollListener;->adapter:Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;

    invoke-virtual {v0}, Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;->getCount()I

    move-result v0

    if-eq p1, v0, :cond_1

    .line 22
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/listeners/scrollListeners/ParallaxScrollListener;->adapter:Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;

    invoke-virtual {v0, p1}, Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;->getItem(I)Lio/github/dreierf/materialintroscreen/SlideFragment;

    move-result-object v0

    .line 23
    invoke-direct {p0, p1}, Lio/github/dreierf/materialintroscreen/listeners/scrollListeners/ParallaxScrollListener;->getNextFragment(I)Lio/github/dreierf/materialintroscreen/SlideFragment;

    move-result-object p1

    if-eqz v0, :cond_0

    .line 25
    instance-of v1, v0, Lio/github/dreierf/materialintroscreen/parallax/Parallaxable;

    if-eqz v1, :cond_0

    .line 26
    move-object v1, v0

    check-cast v1, Lio/github/dreierf/materialintroscreen/parallax/Parallaxable;

    invoke-interface {v1, p2}, Lio/github/dreierf/materialintroscreen/parallax/Parallaxable;->setOffset(F)V

    :cond_0
    if-eqz p1, :cond_1

    .line 29
    instance-of v0, v0, Lio/github/dreierf/materialintroscreen/parallax/Parallaxable;

    if-eqz v0, :cond_1

    .line 30
    check-cast p1, Lio/github/dreierf/materialintroscreen/parallax/Parallaxable;

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr p2, v0

    invoke-interface {p1, p2}, Lio/github/dreierf/materialintroscreen/parallax/Parallaxable;->setOffset(F)V

    :cond_1
    return-void
.end method
