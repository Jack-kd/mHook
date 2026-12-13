.class public Lio/github/dreierf/materialintroscreen/parallax/ParallaxLinearLayout;
.super Landroid/widget/LinearLayout;
.source "ParallaxLinearLayout.java"

# interfaces
.implements Lio/github/dreierf/materialintroscreen/parallax/Parallaxable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/github/dreierf/materialintroscreen/parallax/ParallaxLinearLayout$LayoutParams;
    }
.end annotation


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 16
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 20
    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 24
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method


# virtual methods
.method protected checkLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Z
    .locals 0

    .line 29
    instance-of p1, p1, Lio/github/dreierf/materialintroscreen/parallax/ParallaxLinearLayout$LayoutParams;

    return p1
.end method

.method protected bridge synthetic generateDefaultLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    .locals 1

    .line 13
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/parallax/ParallaxLinearLayout;->generateDefaultLayoutParams()Lio/github/dreierf/materialintroscreen/parallax/ParallaxLinearLayout$LayoutParams;

    move-result-object v0

    return-object v0
.end method

.method protected bridge synthetic generateDefaultLayoutParams()Landroid/widget/LinearLayout$LayoutParams;
    .locals 1

    .line 13
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/parallax/ParallaxLinearLayout;->generateDefaultLayoutParams()Lio/github/dreierf/materialintroscreen/parallax/ParallaxLinearLayout$LayoutParams;

    move-result-object v0

    return-object v0
.end method

.method protected generateDefaultLayoutParams()Lio/github/dreierf/materialintroscreen/parallax/ParallaxLinearLayout$LayoutParams;
    .locals 2

    .line 34
    new-instance v0, Lio/github/dreierf/materialintroscreen/parallax/ParallaxLinearLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Lio/github/dreierf/materialintroscreen/parallax/ParallaxLinearLayout$LayoutParams;-><init>(II)V

    return-object v0
.end method

.method public bridge synthetic generateLayoutParams(Landroid/util/AttributeSet;)Landroid/view/ViewGroup$LayoutParams;
    .locals 0

    .line 13
    invoke-virtual {p0, p1}, Lio/github/dreierf/materialintroscreen/parallax/ParallaxLinearLayout;->generateLayoutParams(Landroid/util/AttributeSet;)Lio/github/dreierf/materialintroscreen/parallax/ParallaxLinearLayout$LayoutParams;

    move-result-object p1

    return-object p1
.end method

.method protected bridge synthetic generateLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Landroid/view/ViewGroup$LayoutParams;
    .locals 0

    .line 13
    invoke-virtual {p0, p1}, Lio/github/dreierf/materialintroscreen/parallax/ParallaxLinearLayout;->generateLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Lio/github/dreierf/materialintroscreen/parallax/ParallaxLinearLayout$LayoutParams;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic generateLayoutParams(Landroid/util/AttributeSet;)Landroid/widget/LinearLayout$LayoutParams;
    .locals 0

    .line 13
    invoke-virtual {p0, p1}, Lio/github/dreierf/materialintroscreen/parallax/ParallaxLinearLayout;->generateLayoutParams(Landroid/util/AttributeSet;)Lio/github/dreierf/materialintroscreen/parallax/ParallaxLinearLayout$LayoutParams;

    move-result-object p1

    return-object p1
.end method

.method protected bridge synthetic generateLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Landroid/widget/LinearLayout$LayoutParams;
    .locals 0

    .line 13
    invoke-virtual {p0, p1}, Lio/github/dreierf/materialintroscreen/parallax/ParallaxLinearLayout;->generateLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Lio/github/dreierf/materialintroscreen/parallax/ParallaxLinearLayout$LayoutParams;

    move-result-object p1

    return-object p1
.end method

.method public generateLayoutParams(Landroid/util/AttributeSet;)Lio/github/dreierf/materialintroscreen/parallax/ParallaxLinearLayout$LayoutParams;
    .locals 2

    .line 39
    new-instance v0, Lio/github/dreierf/materialintroscreen/parallax/ParallaxLinearLayout$LayoutParams;

    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/parallax/ParallaxLinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Lio/github/dreierf/materialintroscreen/parallax/ParallaxLinearLayout$LayoutParams;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-object v0
.end method

.method protected generateLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Lio/github/dreierf/materialintroscreen/parallax/ParallaxLinearLayout$LayoutParams;
    .locals 1

    .line 44
    new-instance v0, Lio/github/dreierf/materialintroscreen/parallax/ParallaxLinearLayout$LayoutParams;

    invoke-direct {v0, p1}, Lio/github/dreierf/materialintroscreen/parallax/ParallaxLinearLayout$LayoutParams;-><init>(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method public setOffset(F)V
    .locals 5

    .line 49
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/parallax/ParallaxLinearLayout;->getChildCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_0
    if-ltz v0, :cond_1

    .line 50
    invoke-virtual {p0, v0}, Lio/github/dreierf/materialintroscreen/parallax/ParallaxLinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 51
    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Lio/github/dreierf/materialintroscreen/parallax/ParallaxLinearLayout$LayoutParams;

    .line 52
    iget v3, v2, Lio/github/dreierf/materialintroscreen/parallax/ParallaxLinearLayout$LayoutParams;->parallaxFactor:F

    const/4 v4, 0x0

    cmpl-float v3, v3, v4

    if-nez v3, :cond_0

    goto :goto_1

    .line 54
    :cond_0
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/parallax/ParallaxLinearLayout;->getWidth()I

    move-result v3

    int-to-float v3, v3

    neg-float v4, p1

    mul-float/2addr v3, v4

    iget v2, v2, Lio/github/dreierf/materialintroscreen/parallax/ParallaxLinearLayout$LayoutParams;->parallaxFactor:F

    mul-float/2addr v3, v2

    invoke-virtual {v1, v3}, Landroid/view/View;->setTranslationX(F)V

    :goto_1
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_1
    return-void
.end method
