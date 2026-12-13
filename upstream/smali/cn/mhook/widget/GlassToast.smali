.class public final Lcn/mhook/widget/GlassToast;
.super Ljava/lang/Object;
.source "GlassToast.java"


# static fields
.field private static final BG_COLOR:I = -0x1

.field private static final BORDER_COLOR:I = -0x1b1713

.field private static final TEXT_COLOR:I = -0xdfdbd6


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static error(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    const v0, -0x3fc6d5

    .line 35
    invoke-static {p0, p1, v0}, Lcn/mhook/widget/GlassToast;->show(Landroid/content/Context;Ljava/lang/String;I)V

    return-void
.end method

.method public static info(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    const v0, -0xb38a6f

    .line 23
    invoke-static {p0, p1, v0}, Lcn/mhook/widget/GlassToast;->show(Landroid/content/Context;Ljava/lang/String;I)V

    return-void
.end method

.method private static show(Landroid/content/Context;Ljava/lang/String;I)V
    .locals 3

    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    .line 39
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    :goto_0
    if-nez p0, :cond_1

    return-void

    .line 43
    :cond_1
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p2

    iget p2, p2, Landroid/util/DisplayMetrics;->density:F

    float-to-int p2, p2

    .line 45
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v1, -0x1

    .line 46
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    int-to-float v1, p2

    const/high16 v2, 0x41200000    # 10.0f

    mul-float/2addr v1, v2

    .line 47
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const v1, -0x1b1713

    .line 48
    invoke-virtual {v0, p2, v1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 50
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 51
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p1, -0xdfdbd6

    .line 52
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p1, 0x41600000    # 14.0f

    .line 53
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setTextSize(F)V

    mul-int/lit8 p1, p2, 0x10

    mul-int/lit8 v2, p2, 0xb

    .line 54
    invoke-virtual {v1, p1, v2, p1, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    const/4 p1, 0x0

    const/4 v2, 0x0

    .line 55
    invoke-virtual {v1, p1, p1, p1, v2}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 56
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 58
    new-instance p1, Landroid/widget/Toast;

    invoke-direct {p1, p0}, Landroid/widget/Toast;-><init>(Landroid/content/Context;)V

    .line 59
    invoke-virtual {p1, v1}, Landroid/widget/Toast;->setView(Landroid/view/View;)V

    mul-int/lit8 p2, p2, 0x5a

    const/16 p0, 0x51

    .line 60
    invoke-virtual {p1, p0, v2, p2}, Landroid/widget/Toast;->setGravity(III)V

    .line 61
    invoke-virtual {p1, v2}, Landroid/widget/Toast;->setDuration(I)V

    .line 62
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method public static success(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    const v0, -0xd061a2

    .line 27
    invoke-static {p0, p1, v0}, Lcn/mhook/widget/GlassToast;->show(Landroid/content/Context;Ljava/lang/String;I)V

    return-void
.end method

.method public static warning(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    const v0, -0x3885ea

    .line 31
    invoke-static {p0, p1, v0}, Lcn/mhook/widget/GlassToast;->show(Landroid/content/Context;Ljava/lang/String;I)V

    return-void
.end method
