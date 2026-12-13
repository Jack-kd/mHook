.class Lcom/tamsiree/rxui/view/loading/TLoadingProfile;
.super Ljava/lang/Object;
.source "TLoadingProfile.java"


# static fields
.field public static final COLOR_DEFAULT_GRADIENT:I

.field public static final CORNER_DEFAULT:I = 0x0

.field public static final MAX_WEIGHT:F = 1.0f

.field public static final MIN_WEIGHT:F = 0.0f

.field public static final USE_GRADIENT_DEFAULT:Z = false


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0xf5

    .line 22
    invoke-static {v0, v0, v0}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    sput v0, Lcom/tamsiree/rxui/view/loading/TLoadingProfile;->COLOR_DEFAULT_GRADIENT:I

    return-void
.end method

.method constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
