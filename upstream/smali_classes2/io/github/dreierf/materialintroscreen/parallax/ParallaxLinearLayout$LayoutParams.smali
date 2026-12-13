.class public Lio/github/dreierf/materialintroscreen/parallax/ParallaxLinearLayout$LayoutParams;
.super Landroid/widget/LinearLayout$LayoutParams;
.source "ParallaxLinearLayout.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/dreierf/materialintroscreen/parallax/ParallaxLinearLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "LayoutParams"
.end annotation


# instance fields
.field parallaxFactor:F


# direct methods
.method constructor <init>(II)V
    .locals 0

    .line 69
    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 p1, 0x0

    .line 59
    iput p1, p0, Lio/github/dreierf/materialintroscreen/parallax/ParallaxLinearLayout$LayoutParams;->parallaxFactor:F

    return-void
.end method

.method constructor <init>(III)V
    .locals 0

    int-to-float p3, p3

    .line 74
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/4 p1, 0x0

    .line 59
    iput p1, p0, Lio/github/dreierf/materialintroscreen/parallax/ParallaxLinearLayout$LayoutParams;->parallaxFactor:F

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 62
    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 v0, 0x0

    .line 59
    iput v0, p0, Lio/github/dreierf/materialintroscreen/parallax/ParallaxLinearLayout$LayoutParams;->parallaxFactor:F

    .line 63
    sget-object v0, Lio/github/dreierf/materialintroscreen/R$styleable;->ParallaxLayout_Layout:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 64
    sget p2, Lio/github/dreierf/materialintroscreen/R$styleable;->ParallaxLayout_Layout_layout_parallaxFactor:I

    iget v0, p0, Lio/github/dreierf/materialintroscreen/parallax/ParallaxLinearLayout$LayoutParams;->parallaxFactor:F

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result p2

    iput p2, p0, Lio/github/dreierf/materialintroscreen/parallax/ParallaxLinearLayout$LayoutParams;->parallaxFactor:F

    .line 65
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method

.method constructor <init>(Landroid/view/ViewGroup$LayoutParams;)V
    .locals 0

    .line 78
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(Landroid/view/ViewGroup$LayoutParams;)V

    const/4 p1, 0x0

    .line 59
    iput p1, p0, Lio/github/dreierf/materialintroscreen/parallax/ParallaxLinearLayout$LayoutParams;->parallaxFactor:F

    return-void
.end method

.method constructor <init>(Landroid/view/ViewGroup$MarginLayoutParams;)V
    .locals 0

    .line 83
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(Landroid/view/ViewGroup$MarginLayoutParams;)V

    const/4 p1, 0x0

    .line 59
    iput p1, p0, Lio/github/dreierf/materialintroscreen/parallax/ParallaxLinearLayout$LayoutParams;->parallaxFactor:F

    return-void
.end method
