.class public Lio/github/dreierf/materialintroscreen/animations/translations/DefaultAlphaTranslation;
.super Ljava/lang/Object;
.source "DefaultAlphaTranslation.java"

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

    const/high16 p2, 0x3f800000    # 1.0f

    .line 11
    invoke-virtual {p1, p2}, Landroid/view/View;->setAlpha(F)V

    return-void
.end method
