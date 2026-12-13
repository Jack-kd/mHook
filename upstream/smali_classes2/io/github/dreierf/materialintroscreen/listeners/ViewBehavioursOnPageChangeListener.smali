.class public Lio/github/dreierf/materialintroscreen/listeners/ViewBehavioursOnPageChangeListener;
.super Ljava/lang/Object;
.source "ViewBehavioursOnPageChangeListener.java"

# interfaces
.implements Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$OnPageChangeListener;


# instance fields
.field private final adapter:Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;

.field private listeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lio/github/dreierf/materialintroscreen/listeners/IPageSelectedListener;",
            ">;"
        }
    .end annotation
.end field

.field private pageScrolledListeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lio/github/dreierf/materialintroscreen/listeners/IPageScrolledListener;",
            ">;"
        }
    .end annotation
.end field

.field private wrappers:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lio/github/dreierf/materialintroscreen/animations/ViewTranslationWrapper;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;)V
    .locals 1

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lio/github/dreierf/materialintroscreen/listeners/ViewBehavioursOnPageChangeListener;->listeners:Ljava/util/List;

    .line 15
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lio/github/dreierf/materialintroscreen/listeners/ViewBehavioursOnPageChangeListener;->wrappers:Ljava/util/List;

    .line 16
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lio/github/dreierf/materialintroscreen/listeners/ViewBehavioursOnPageChangeListener;->pageScrolledListeners:Ljava/util/List;

    .line 19
    iput-object p1, p0, Lio/github/dreierf/materialintroscreen/listeners/ViewBehavioursOnPageChangeListener;->adapter:Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;

    return-void
.end method

.method private isFirstSlide(I)Z
    .locals 0

    if-nez p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method


# virtual methods
.method public onPageScrollStateChanged(I)V
    .locals 0

    return-void
.end method

.method public onPageScrolled(IFI)V
    .locals 1

    .line 39
    invoke-direct {p0, p1}, Lio/github/dreierf/materialintroscreen/listeners/ViewBehavioursOnPageChangeListener;->isFirstSlide(I)Z

    move-result p3

    if-eqz p3, :cond_0

    .line 40
    iget-object p3, p0, Lio/github/dreierf/materialintroscreen/listeners/ViewBehavioursOnPageChangeListener;->wrappers:Ljava/util/List;

    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :goto_0
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/github/dreierf/materialintroscreen/animations/ViewTranslationWrapper;

    .line 41
    invoke-virtual {v0, p2}, Lio/github/dreierf/materialintroscreen/animations/ViewTranslationWrapper;->enterTranslate(F)V

    goto :goto_0

    .line 43
    :cond_0
    iget-object p3, p0, Lio/github/dreierf/materialintroscreen/listeners/ViewBehavioursOnPageChangeListener;->adapter:Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;

    invoke-virtual {p3, p1}, Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;->isLastSlide(I)Z

    move-result p3

    if-eqz p3, :cond_1

    .line 44
    iget-object p3, p0, Lio/github/dreierf/materialintroscreen/listeners/ViewBehavioursOnPageChangeListener;->wrappers:Ljava/util/List;

    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :goto_1
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/github/dreierf/materialintroscreen/animations/ViewTranslationWrapper;

    .line 45
    invoke-virtual {v0, p2}, Lio/github/dreierf/materialintroscreen/animations/ViewTranslationWrapper;->exitTranslate(F)V

    goto :goto_1

    .line 48
    :cond_1
    iget-object p3, p0, Lio/github/dreierf/materialintroscreen/listeners/ViewBehavioursOnPageChangeListener;->wrappers:Ljava/util/List;

    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :goto_2
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/github/dreierf/materialintroscreen/animations/ViewTranslationWrapper;

    .line 49
    invoke-virtual {v0, p2}, Lio/github/dreierf/materialintroscreen/animations/ViewTranslationWrapper;->defaultTranslate(F)V

    goto :goto_2

    .line 53
    :cond_2
    iget-object p3, p0, Lio/github/dreierf/materialintroscreen/listeners/ViewBehavioursOnPageChangeListener;->pageScrolledListeners:Ljava/util/List;

    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :goto_3
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/github/dreierf/materialintroscreen/listeners/IPageScrolledListener;

    .line 54
    invoke-interface {v0, p1, p2}, Lio/github/dreierf/materialintroscreen/listeners/IPageScrolledListener;->pageScrolled(IF)V

    goto :goto_3

    :cond_3
    return-void
.end method

.method public onPageSelected(I)V
    .locals 2

    .line 60
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/listeners/ViewBehavioursOnPageChangeListener;->listeners:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/github/dreierf/materialintroscreen/listeners/IPageSelectedListener;

    .line 61
    invoke-interface {v1, p1}, Lio/github/dreierf/materialintroscreen/listeners/IPageSelectedListener;->pageSelected(I)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public registerOnPageScrolled(Lio/github/dreierf/materialintroscreen/listeners/IPageScrolledListener;)Lio/github/dreierf/materialintroscreen/listeners/ViewBehavioursOnPageChangeListener;
    .locals 1

    .line 33
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/listeners/ViewBehavioursOnPageChangeListener;->pageScrolledListeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public registerPageSelectedListener(Lio/github/dreierf/materialintroscreen/listeners/IPageSelectedListener;)Lio/github/dreierf/materialintroscreen/listeners/ViewBehavioursOnPageChangeListener;
    .locals 1

    .line 23
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/listeners/ViewBehavioursOnPageChangeListener;->listeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public registerViewTranslationWrapper(Lio/github/dreierf/materialintroscreen/animations/ViewTranslationWrapper;)Lio/github/dreierf/materialintroscreen/listeners/ViewBehavioursOnPageChangeListener;
    .locals 1

    .line 28
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/listeners/ViewBehavioursOnPageChangeListener;->wrappers:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method
