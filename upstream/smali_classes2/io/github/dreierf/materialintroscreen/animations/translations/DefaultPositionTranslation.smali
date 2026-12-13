.class public Lio/github/dreierf/materialintroscreen/animations/translations/DefaultPositionTranslation;
.super Ljava/lang/Object;
.source "DefaultPositionTranslation.java"

# interfaces
.implements Lio/github/dreierf/materialintroscreen/animations/IViewTranslation;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public translate(Landroid/view/View;F)V
    .locals 0

    const/4 p2, 0x0

    .line 11
    invoke-virtual {p1, p2}, Landroid/view/View;->setTranslationY(F)V

    return-void
.end method
