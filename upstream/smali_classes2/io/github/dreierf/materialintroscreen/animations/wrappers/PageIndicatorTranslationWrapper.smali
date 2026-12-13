.class public Lio/github/dreierf/materialintroscreen/animations/wrappers/PageIndicatorTranslationWrapper;
.super Lio/github/dreierf/materialintroscreen/animations/ViewTranslationWrapper;
.source "PageIndicatorTranslationWrapper.java"


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .locals 1

    .line 11
    invoke-direct {p0, p1}, Lio/github/dreierf/materialintroscreen/animations/ViewTranslationWrapper;-><init>(Landroid/view/View;)V

    .line 13
    new-instance p1, Lio/github/dreierf/materialintroscreen/animations/translations/DefaultPositionTranslation;

    invoke-direct {p1}, Lio/github/dreierf/materialintroscreen/animations/translations/DefaultPositionTranslation;-><init>()V

    invoke-virtual {p0, p1}, Lio/github/dreierf/materialintroscreen/animations/wrappers/PageIndicatorTranslationWrapper;->setDefaultTranslation(Lio/github/dreierf/materialintroscreen/animations/IViewTranslation;)Lio/github/dreierf/materialintroscreen/animations/ViewTranslationWrapper;

    move-result-object p1

    new-instance v0, Lio/github/dreierf/materialintroscreen/animations/translations/ExitDefaultTranslation;

    invoke-direct {v0}, Lio/github/dreierf/materialintroscreen/animations/translations/ExitDefaultTranslation;-><init>()V

    .line 14
    invoke-virtual {p1, v0}, Lio/github/dreierf/materialintroscreen/animations/ViewTranslationWrapper;->setExitTranslation(Lio/github/dreierf/materialintroscreen/animations/IViewTranslation;)Lio/github/dreierf/materialintroscreen/animations/ViewTranslationWrapper;

    return-void
.end method
