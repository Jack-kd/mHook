.class public final Lcn/mhook/widget/GlassShadows;
.super Ljava/lang/Object;
.source "GlassShadows.java"


# static fields
.field public static final WARM_SHADOW:I = 0x143c2814


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static apply(Landroid/view/View;FF)V
    .locals 1

    const v0, 0x143c2814

    .line 21
    invoke-static {p0, p1, p2, v0}, Lcn/mhook/widget/GlassShadows;->apply(Landroid/view/View;FFI)V

    return-void
.end method

.method public static apply(Landroid/view/View;FFI)V
    .locals 2

    .line 26
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v1, 0x1

    .line 25
    invoke-static {v1, p1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    .line 27
    invoke-virtual {p0, p2}, Landroid/view/View;->setElevation(F)V

    .line 28
    new-instance p2, Lcn/mhook/widget/GlassShadows$1;

    invoke-direct {p2, p1}, Lcn/mhook/widget/GlassShadows$1;-><init>(F)V

    invoke-virtual {p0, p2}, Landroid/view/View;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    const/4 p1, 0x0

    .line 34
    invoke-virtual {p0, p1}, Landroid/view/View;->setClipToOutline(Z)V

    .line 35
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p2, 0x1c

    if-lt p1, p2, :cond_0

    .line 36
    invoke-virtual {p0, p3}, Landroid/view/View;->setOutlineAmbientShadowColor(I)V

    .line 37
    invoke-virtual {p0, p3}, Landroid/view/View;->setOutlineSpotShadowColor(I)V

    :cond_0
    return-void
.end method
