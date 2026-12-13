.class public Lio/github/dreierf/materialintroscreen/animations/wrappers/SkipButtonTranslationWrapper;
.super Lio/github/dreierf/materialintroscreen/animations/ViewTranslationWrapper;
.source "SkipButtonTranslationWrapper.java"


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .locals 1

    .line 12
    invoke-direct {p0, p1}, Lio/github/dreierf/materialintroscreen/animations/ViewTranslationWrapper;-><init>(Landroid/view/View;)V

    .line 14
    new-instance p1, Lio/github/dreierf/materialintroscreen/animations/translations/EnterDefaultTranslation;

    invoke-direct {p1}, Lio/github/dreierf/materialintroscreen/animations/translations/EnterDefaultTranslation;-><init>()V

    invoke-virtual {p0, p1}, Lio/github/dreierf/materialintroscreen/animations/wrappers/SkipButtonTranslationWrapper;->setEnterTranslation(Lio/github/dreierf/materialintroscreen/animations/IViewTranslation;)Lio/github/dreierf/materialintroscreen/animations/ViewTranslationWrapper;

    move-result-object p1

    new-instance v0, Lio/github/dreierf/materialintroscreen/animations/translations/DefaultPositionTranslation;

    invoke-direct {v0}, Lio/github/dreierf/materialintroscreen/animations/translations/DefaultPositionTranslation;-><init>()V

    .line 15
    invoke-virtual {p1, v0}, Lio/github/dreierf/materialintroscreen/animations/ViewTranslationWrapper;->setDefaultTranslation(Lio/github/dreierf/materialintroscreen/animations/IViewTranslation;)Lio/github/dreierf/materialintroscreen/animations/ViewTranslationWrapper;

    move-result-object p1

    new-instance v0, Lio/github/dreierf/materialintroscreen/animations/translations/ExitDefaultTranslation;

    invoke-direct {v0}, Lio/github/dreierf/materialintroscreen/animations/translations/ExitDefaultTranslation;-><init>()V

    .line 16
    invoke-virtual {p1, v0}, Lio/github/dreierf/materialintroscreen/animations/ViewTranslationWrapper;->setExitTranslation(Lio/github/dreierf/materialintroscreen/animations/IViewTranslation;)Lio/github/dreierf/materialintroscreen/animations/ViewTranslationWrapper;

    return-void
.end method
