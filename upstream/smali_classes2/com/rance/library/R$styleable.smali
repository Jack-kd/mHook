.class public final Lcom/rance/library/R$styleable;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/rance/library/R;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "styleable"
.end annotation


# static fields
.field public static Capability:[I = null

.field public static Capability_queryPatterns:I = 0x0

.field public static Capability_shortcutMatchRequired:I = 0x1

.field public static ColorStateListItem:[I = null

.field public static ColorStateListItem_alpha:I = 0x3

.field public static ColorStateListItem_android_alpha:I = 0x1

.field public static ColorStateListItem_android_color:I = 0x0

.field public static ColorStateListItem_android_lStar:I = 0x2

.field public static ColorStateListItem_lStar:I = 0x4

.field public static FontFamily:[I = null

.field public static FontFamilyFont:[I = null

.field public static FontFamilyFont_android_font:I = 0x0

.field public static FontFamilyFont_android_fontStyle:I = 0x2

.field public static FontFamilyFont_android_fontVariationSettings:I = 0x4

.field public static FontFamilyFont_android_fontWeight:I = 0x1

.field public static FontFamilyFont_android_ttcIndex:I = 0x3

.field public static FontFamilyFont_font:I = 0x5

.field public static FontFamilyFont_fontStyle:I = 0x6

.field public static FontFamilyFont_fontVariationSettings:I = 0x7

.field public static FontFamilyFont_fontWeight:I = 0x8

.field public static FontFamilyFont_ttcIndex:I = 0x9

.field public static FontFamily_fontProviderAuthority:I = 0x0

.field public static FontFamily_fontProviderCerts:I = 0x1

.field public static FontFamily_fontProviderFetchStrategy:I = 0x2

.field public static FontFamily_fontProviderFetchTimeout:I = 0x3

.field public static FontFamily_fontProviderPackage:I = 0x4

.field public static FontFamily_fontProviderQuery:I = 0x5

.field public static FontFamily_fontProviderSystemFontFamily:I = 0x6

.field public static GradientColor:[I = null

.field public static GradientColorItem:[I = null

.field public static GradientColorItem_android_color:I = 0x0

.field public static GradientColorItem_android_offset:I = 0x1

.field public static GradientColor_android_centerColor:I = 0x7

.field public static GradientColor_android_centerX:I = 0x3

.field public static GradientColor_android_centerY:I = 0x4

.field public static GradientColor_android_endColor:I = 0x1

.field public static GradientColor_android_endX:I = 0xa

.field public static GradientColor_android_endY:I = 0xb

.field public static GradientColor_android_gradientRadius:I = 0x5

.field public static GradientColor_android_startColor:I = 0x0

.field public static GradientColor_android_startX:I = 0x8

.field public static GradientColor_android_startY:I = 0x9

.field public static GradientColor_android_tileMode:I = 0x6

.field public static GradientColor_android_type:I = 0x2

.field public static SectorMenuButton:[I = null

.field public static SectorMenuButton_aebAnimDurationMillis:I = 0x0

.field public static SectorMenuButton_aebBlurBackground:I = 0x1

.field public static SectorMenuButton_aebBlurRadius:I = 0x2

.field public static SectorMenuButton_aebButtonElevation:I = 0x3

.field public static SectorMenuButton_aebButtonGapDp:I = 0x4

.field public static SectorMenuButton_aebEndAngleDegree:I = 0x5

.field public static SectorMenuButton_aebIsSelectionMode:I = 0x6

.field public static SectorMenuButton_aebMainButtonRotateAnimDurationMillis:I = 0x7

.field public static SectorMenuButton_aebMainButtonRotateDegree:I = 0x8

.field public static SectorMenuButton_aebMainButtonSizeDp:I = 0x9

.field public static SectorMenuButton_aebMainButtonTextColor:I = 0xa

.field public static SectorMenuButton_aebMainButtonTextSizeSp:I = 0xb

.field public static SectorMenuButton_aebMaskBackgroundColor:I = 0xc

.field public static SectorMenuButton_aebRippleColor:I = 0xd

.field public static SectorMenuButton_aebRippleEffect:I = 0xe

.field public static SectorMenuButton_aebStartAngleDegree:I = 0xf

.field public static SectorMenuButton_aebSubButtonSizeDp:I = 0x10

.field public static SectorMenuButton_aebSubButtonTextColor:I = 0x11

.field public static SectorMenuButton_aebSubButtonTextSizeSp:I = 0x12


# direct methods
.method public static constructor <clinit>()V
    .locals 5

    const v0, 0x7f04055a

    const v1, 0x7f0405be

    filled-new-array {v0, v1}, [I

    move-result-object v0

    sput-object v0, Lcom/rance/library/R$styleable;->Capability:[I

    const v0, 0x7f040058

    const v1, 0x7f0402a9

    const v2, 0x10101a5

    const v3, 0x101031f

    const v4, 0x1010647

    filled-new-array {v2, v3, v4, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lcom/rance/library/R$styleable;->ColorStateListItem:[I

    const/4 v0, 0x7

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/rance/library/R$styleable;->FontFamily:[I

    const/16 v0, 0xa

    new-array v0, v0, [I

    fill-array-data v0, :array_1

    sput-object v0, Lcom/rance/library/R$styleable;->FontFamilyFont:[I

    const/16 v0, 0xc

    new-array v0, v0, [I

    fill-array-data v0, :array_2

    sput-object v0, Lcom/rance/library/R$styleable;->GradientColor:[I

    const v0, 0x1010514

    filled-new-array {v2, v0}, [I

    move-result-object v0

    sput-object v0, Lcom/rance/library/R$styleable;->GradientColorItem:[I

    const/16 v0, 0x13

    new-array v0, v0, [I

    fill-array-data v0, :array_3

    sput-object v0, Lcom/rance/library/R$styleable;->SectorMenuButton:[I

    return-void

    :array_0
    .array-data 4
        0x7f040231
        0x7f040232
        0x7f040233
        0x7f040234
        0x7f040235
        0x7f040236
        0x7f040237
    .end array-data

    :array_1
    .array-data 4
        0x1010532
        0x1010533
        0x101053f
        0x101056f
        0x1010570
        0x7f04022f
        0x7f040238
        0x7f040239
        0x7f04023a
        0x7f0406be
    .end array-data

    :array_2
    .array-data 4
        0x101019d
        0x101019e
        0x10101a1
        0x10101a2
        0x10101a3
        0x10101a4
        0x1010201
        0x101020b
        0x1010510
        0x1010511
        0x1010512
        0x1010513
    .end array-data

    :array_3
    .array-data 4
        0x7f04003f
        0x7f040040
        0x7f040041
        0x7f040042
        0x7f040043
        0x7f040044
        0x7f040045
        0x7f040046
        0x7f040047
        0x7f040048
        0x7f040049
        0x7f04004a
        0x7f04004b
        0x7f04004c
        0x7f04004d
        0x7f04004e
        0x7f04004f
        0x7f040050
        0x7f040051
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
