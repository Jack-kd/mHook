.class public Lio/github/dreierf/materialintroscreen/animations/ViewTranslationWrapper;
.super Ljava/lang/Object;
.source "ViewTranslationWrapper.java"


# instance fields
.field private defaultTranslation:Lio/github/dreierf/materialintroscreen/animations/IViewTranslation;

.field private enterTranslation:Lio/github/dreierf/materialintroscreen/animations/IViewTranslation;

.field private errorAnimation:Landroid/view/animation/Animation;

.field private exitTranslation:Lio/github/dreierf/materialintroscreen/animations/IViewTranslation;

.field private view:Landroid/view/View;


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    iput-object p1, p0, Lio/github/dreierf/materialintroscreen/animations/ViewTranslationWrapper;->view:Landroid/view/View;

    .line 22
    new-instance p1, Lio/github/dreierf/materialintroscreen/animations/translations/NoTranslation;

    invoke-direct {p1}, Lio/github/dreierf/materialintroscreen/animations/translations/NoTranslation;-><init>()V

    iput-object p1, p0, Lio/github/dreierf/materialintroscreen/animations/ViewTranslationWrapper;->enterTranslation:Lio/github/dreierf/materialintroscreen/animations/IViewTranslation;

    .line 23
    new-instance p1, Lio/github/dreierf/materialintroscreen/animations/translations/NoTranslation;

    invoke-direct {p1}, Lio/github/dreierf/materialintroscreen/animations/translations/NoTranslation;-><init>()V

    iput-object p1, p0, Lio/github/dreierf/materialintroscreen/animations/ViewTranslationWrapper;->exitTranslation:Lio/github/dreierf/materialintroscreen/animations/IViewTranslation;

    const/4 p1, 0x0

    .line 24
    invoke-virtual {p0, p1}, Lio/github/dreierf/materialintroscreen/animations/ViewTranslationWrapper;->setErrorAnimation(I)Lio/github/dreierf/materialintroscreen/animations/ViewTranslationWrapper;

    return-void
.end method


# virtual methods
.method public defaultTranslate(F)V
    .locals 2

    .line 82
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/animations/ViewTranslationWrapper;->defaultTranslation:Lio/github/dreierf/materialintroscreen/animations/IViewTranslation;

    iget-object v1, p0, Lio/github/dreierf/materialintroscreen/animations/ViewTranslationWrapper;->view:Landroid/view/View;

    invoke-interface {v0, v1, p1}, Lio/github/dreierf/materialintroscreen/animations/IViewTranslation;->translate(Landroid/view/View;F)V

    return-void
.end method

.method public enterTranslate(F)V
    .locals 2

    .line 74
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/animations/ViewTranslationWrapper;->enterTranslation:Lio/github/dreierf/materialintroscreen/animations/IViewTranslation;

    iget-object v1, p0, Lio/github/dreierf/materialintroscreen/animations/ViewTranslationWrapper;->view:Landroid/view/View;

    invoke-interface {v0, v1, p1}, Lio/github/dreierf/materialintroscreen/animations/IViewTranslation;->translate(Landroid/view/View;F)V

    return-void
.end method

.method public error()V
    .locals 2

    .line 86
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/animations/ViewTranslationWrapper;->errorAnimation:Landroid/view/animation/Animation;

    if-eqz v0, :cond_0

    .line 87
    iget-object v1, p0, Lio/github/dreierf/materialintroscreen/animations/ViewTranslationWrapper;->view:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    :cond_0
    return-void
.end method

.method public exitTranslate(F)V
    .locals 2

    .line 78
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/animations/ViewTranslationWrapper;->exitTranslation:Lio/github/dreierf/materialintroscreen/animations/IViewTranslation;

    iget-object v1, p0, Lio/github/dreierf/materialintroscreen/animations/ViewTranslationWrapper;->view:Landroid/view/View;

    invoke-interface {v0, v1, p1}, Lio/github/dreierf/materialintroscreen/animations/IViewTranslation;->translate(Landroid/view/View;F)V

    return-void
.end method

.method public setDefaultTranslation(Lio/github/dreierf/materialintroscreen/animations/IViewTranslation;)Lio/github/dreierf/materialintroscreen/animations/ViewTranslationWrapper;
    .locals 0

    .line 56
    iput-object p1, p0, Lio/github/dreierf/materialintroscreen/animations/ViewTranslationWrapper;->defaultTranslation:Lio/github/dreierf/materialintroscreen/animations/IViewTranslation;

    return-object p0
.end method

.method public setEnterTranslation(Lio/github/dreierf/materialintroscreen/animations/IViewTranslation;)Lio/github/dreierf/materialintroscreen/animations/ViewTranslationWrapper;
    .locals 0

    .line 34
    iput-object p1, p0, Lio/github/dreierf/materialintroscreen/animations/ViewTranslationWrapper;->enterTranslation:Lio/github/dreierf/materialintroscreen/animations/IViewTranslation;

    return-object p0
.end method

.method public setErrorAnimation(I)Lio/github/dreierf/materialintroscreen/animations/ViewTranslationWrapper;
    .locals 1

    if-eqz p1, :cond_0

    .line 68
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/animations/ViewTranslationWrapper;->view:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object p1

    iput-object p1, p0, Lio/github/dreierf/materialintroscreen/animations/ViewTranslationWrapper;->errorAnimation:Landroid/view/animation/Animation;

    :cond_0
    return-object p0
.end method

.method public setExitTranslation(Lio/github/dreierf/materialintroscreen/animations/IViewTranslation;)Lio/github/dreierf/materialintroscreen/animations/ViewTranslationWrapper;
    .locals 0

    .line 45
    iput-object p1, p0, Lio/github/dreierf/materialintroscreen/animations/ViewTranslationWrapper;->exitTranslation:Lio/github/dreierf/materialintroscreen/animations/IViewTranslation;

    return-object p0
.end method
