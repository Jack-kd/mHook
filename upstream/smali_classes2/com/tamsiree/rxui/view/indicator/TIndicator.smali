.class public final Lcom/tamsiree/rxui/view/indicator/TIndicator;
.super Landroid/view/View;
.source "TIndicator.kt"

# interfaces
.implements Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tamsiree/rxui/view/indicator/TIndicator$InternalRecyclerScrollListener;,
        Lcom/tamsiree/rxui/view/indicator/TIndicator$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nTIndicator.kt\nKotlin\n*S Kotlin\n*F\n+ 1 TIndicator.kt\ncom/tamsiree/rxui/view/indicator/TIndicator\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,417:1\n1360#2:418\n1429#2,3:419\n1642#2,2:422\n*E\n*S KotlinDebug\n*F\n+ 1 TIndicator.kt\ncom/tamsiree/rxui/view/indicator/TIndicator\n*L\n142#1:418\n142#1,3:419\n143#1,2:422\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000b\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0007\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u000f\n\u0002\u0018\u0002\n\u0002\u0008\u000c\u0018\u0000 >2\u00020\u00012\u00020\u0002:\u0002>?B%\u0008\u0007\u0012\u0006\u0010\u0003\u001a\u00020\u0004\u0012\n\u0008\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u0006\u0012\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u0008\u00a2\u0006\u0002\u0010\tJ\u0010\u0010#\u001a\u00020$2\u0008\u0010\u0018\u001a\u0004\u0018\u00010\u0019J\u0010\u0010%\u001a\u00020$2\u0008\u0010!\u001a\u0004\u0018\u00010\"J\u0008\u0010&\u001a\u00020\u0008H\u0002J\u0008\u0010\'\u001a\u00020\u0008H\u0002J\u0010\u0010(\u001a\u00020\u00172\u0006\u0010)\u001a\u00020\u0008H\u0002J\u0008\u0010*\u001a\u00020\u0008H\u0002J\u0008\u0010+\u001a\u00020\u0008H\u0002J\u0010\u0010,\u001a\u00020\r2\u0006\u0010-\u001a\u00020\u0017H\u0002J\u0010\u0010.\u001a\u00020\u00082\u0006\u0010/\u001a\u00020\u0008H\u0002J\u0010\u00100\u001a\u00020\u00172\u0006\u0010-\u001a\u00020\u0017H\u0002J\u0008\u00101\u001a\u00020\u001fH\u0002J\u0010\u00102\u001a\u00020$2\u0006\u00103\u001a\u000204H\u0014J\u0018\u00105\u001a\u00020$2\u0006\u00106\u001a\u00020\u00082\u0006\u00107\u001a\u00020\u0008H\u0014J\u0010\u00108\u001a\u00020$2\u0006\u00109\u001a\u00020\u0008H\u0016J \u0010:\u001a\u00020$2\u0006\u0010/\u001a\u00020\u00082\u0006\u0010;\u001a\u00020\u00172\u0006\u0010<\u001a\u00020\u0008H\u0016J\u0010\u0010=\u001a\u00020$2\u0006\u0010/\u001a\u00020\u0008H\u0016R\u0012\u0010\n\u001a\u00020\u00088\u0002@\u0002X\u0083\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\rX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0012\u001a\u0008\u0018\u00010\u0013R\u00020\u0000X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0014\u001a\u00020\u0015X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0016\u001a\u00020\u0017X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0018\u001a\u0004\u0018\u00010\u0019X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0012\u0010\u001a\u001a\u00020\u00088\u0002@\u0002X\u0083\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001b\u001a\u00020\rX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001c\u001a\u00020\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001d\u001a\u00020\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001e\u001a\u00020\u001fX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010 \u001a\u00020\u001fX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010!\u001a\u0004\u0018\u00010\"X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006@"
    }
    d2 = {
        "Lcom/tamsiree/rxui/view/indicator/TIndicator;",
        "Landroid/view/View;",
        "Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;",
        "context",
        "Landroid/content/Context;",
        "attrs",
        "Landroid/util/AttributeSet;",
        "defStyle",
        "",
        "(Landroid/content/Context;Landroid/util/AttributeSet;I)V",
        "dotColor",
        "dotCount",
        "dotPaint",
        "Landroid/graphics/Paint;",
        "dotRadiusPx",
        "dotSeparationDistancePx",
        "fadingDotCount",
        "intermediateSelectedItemPosition",
        "internalRecyclerScrollListener",
        "Lcom/tamsiree/rxui/view/indicator/TIndicator$InternalRecyclerScrollListener;",
        "interpolator",
        "Landroid/view/animation/DecelerateInterpolator;",
        "offsetPercent",
        "",
        "recyclerView",
        "Landroidx/recyclerview/widget/RecyclerView;",
        "selectedDotColor",
        "selectedDotPaint",
        "selectedDotRadiusPx",
        "selectedItemPosition",
        "supportRtl",
        "",
        "verticalSupport",
        "viewPager",
        "Landroidx/viewpager/widget/ViewPager;",
        "attachToRecyclerView",
        "",
        "attachToViewPager",
        "getCalculatedWidth",
        "getDistanceBetweenTheCenterOfTwoDots",
        "getDotCoordinate",
        "pagerPosition",
        "getDotYCoordinate",
        "getPagerItemCount",
        "getPaint",
        "coordinate",
        "getRTLPosition",
        "position",
        "getRadius",
        "isRtl",
        "onDraw",
        "canvas",
        "Landroid/graphics/Canvas;",
        "onMeasure",
        "widthMeasureSpec",
        "heightMeasureSpec",
        "onPageScrollStateChanged",
        "state",
        "onPageScrolled",
        "positionOffset",
        "positionOffsetPixels",
        "onPageSelected",
        "Companion",
        "InternalRecyclerScrollListener",
        "RxUI_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x1,
        0x10
    }
.end annotation


# static fields
.field public static final Companion:Lcom/tamsiree/rxui/view/indicator/TIndicator$Companion;

.field private static final DEFAULT_DOT_COUNT:I = 0x5

.field private static final DEFAULT_DOT_RADIUS_DP:I = 0x4

.field private static final DEFAULT_DOT_SEPARATION_DISTANCE_DP:I = 0xa

.field private static final DEFAULT_FADING_DOT_COUNT:I = 0x1

.field private static final DEFAULT_SELECTED_DOT_RADIUS_DP:F = 5.5f


# instance fields
.field private _$_findViewCache:Ljava/util/HashMap;

.field private dotColor:I

.field private dotCount:I

.field private final dotPaint:Landroid/graphics/Paint;

.field private dotRadiusPx:I

.field private dotSeparationDistancePx:I

.field private fadingDotCount:I

.field private intermediateSelectedItemPosition:I

.field private internalRecyclerScrollListener:Lcom/tamsiree/rxui/view/indicator/TIndicator$InternalRecyclerScrollListener;

.field private final interpolator:Landroid/view/animation/DecelerateInterpolator;

.field private offsetPercent:F

.field private recyclerView:Landroidx/recyclerview/widget/RecyclerView;

.field private selectedDotColor:I

.field private final selectedDotPaint:Landroid/graphics/Paint;

.field private selectedDotRadiusPx:I

.field private selectedItemPosition:I

.field private supportRtl:Z

.field private verticalSupport:Z

.field private viewPager:Landroidx/viewpager/widget/ViewPager;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/tamsiree/rxui/view/indicator/TIndicator$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/tamsiree/rxui/view/indicator/TIndicator$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/tamsiree/rxui/view/indicator/TIndicator;->Companion:Lcom/tamsiree/rxui/view/indicator/TIndicator$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 6

    const/4 v4, 0x6

    const/4 v5, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/tamsiree/rxui/view/indicator/TIndicator;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 6

    const/4 v4, 0x4

    const/4 v5, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    invoke-direct/range {v0 .. v5}, Lcom/tamsiree/rxui/view/indicator/TIndicator;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 5

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 22
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 39
    new-instance p3, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {p3}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    iput-object p3, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator;->interpolator:Landroid/view/animation/DecelerateInterpolator;

    const/4 p3, 0x5

    .line 41
    iput p3, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator;->dotCount:I

    const/4 v0, 0x1

    .line 42
    iput v0, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator;->fadingDotCount:I

    const/high16 v1, 0x40b00000    # 5.5f

    .line 43
    invoke-static {p1, v1}, Lcom/tamsiree/rxkit/RxImageTool;->dp2px(Landroid/content/Context;F)I

    move-result v1

    iput v1, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator;->selectedDotRadiusPx:I

    const/4 v1, 0x4

    int-to-float v1, v1

    .line 44
    invoke-static {p1, v1}, Lcom/tamsiree/rxkit/RxImageTool;->dp2px(Landroid/content/Context;F)I

    move-result v1

    iput v1, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator;->dotRadiusPx:I

    const/16 v1, 0xa

    int-to-float v1, v1

    .line 46
    invoke-static {p1, v1}, Lcom/tamsiree/rxkit/RxImageTool;->dp2px(Landroid/content/Context;F)I

    move-result v1

    iput v1, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator;->dotSeparationDistancePx:I

    .line 51
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/indicator/TIndicator;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/tamsiree/rxui/R$color;->default_dot_color:I

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    iput v1, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator;->dotColor:I

    .line 55
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/indicator/TIndicator;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 56
    sget v2, Lcom/tamsiree/rxui/R$color;->default_selected_dot_color:I

    .line 54
    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    iput v1, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator;->selectedDotColor:I

    .line 58
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    iput-object v1, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator;->selectedDotPaint:Landroid/graphics/Paint;

    .line 59
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2}, Landroid/graphics/Paint;-><init>()V

    iput-object v2, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator;->dotPaint:Landroid/graphics/Paint;

    if-eqz p2, :cond_0

    .line 79
    invoke-virtual {p1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p1

    .line 81
    sget-object v3, Lcom/tamsiree/rxui/R$styleable;->TIndicator:[I

    const/4 v4, 0x0

    .line 79
    invoke-virtual {p1, p2, v3, v4, v4}, Landroid/content/res/Resources$Theme;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 86
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TIndicator_dotCount:I

    .line 85
    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator;->dotCount:I

    .line 90
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TIndicator_fadingDotCount:I

    .line 89
    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator;->fadingDotCount:I

    .line 94
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TIndicator_dotRadius:I

    .line 95
    iget p3, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator;->dotRadiusPx:I

    .line 93
    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator;->dotRadiusPx:I

    .line 98
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TIndicator_selectedDotRadius:I

    .line 99
    iget p3, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator;->selectedDotRadiusPx:I

    .line 97
    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator;->selectedDotRadiusPx:I

    .line 101
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TIndicator_dotColor:I

    iget p3, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator;->dotColor:I

    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator;->dotColor:I

    .line 103
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TIndicator_selectedDotColor:I

    .line 104
    iget p3, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator;->selectedDotColor:I

    .line 102
    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator;->selectedDotColor:I

    .line 107
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TIndicator_dotSeparation:I

    .line 108
    iget p3, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator;->dotSeparationDistancePx:I

    .line 106
    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator;->dotSeparationDistancePx:I

    .line 111
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TIndicator_supportRTL:I

    invoke-virtual {p1, p2, v4}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    iput-boolean p2, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator;->supportRtl:Z

    .line 113
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TIndicator_verticalSupport:I

    .line 112
    invoke-virtual {p1, p2, v4}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p1

    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator;->verticalSupport:Z

    .line 119
    :cond_0
    sget-object p1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, p1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 120
    iget p1, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator;->selectedDotColor:I

    invoke-virtual {v1, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 121
    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 124
    sget-object p1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, p1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 125
    iget p1, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator;->dotColor:I

    invoke-virtual {v2, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 126
    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    return-void
.end method

.method public synthetic constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;IILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_0

    const/4 p2, 0x0

    .line 20
    move-object p5, p2

    check-cast p5, Landroid/util/AttributeSet;

    :cond_0
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_1

    const/4 p3, 0x0

    .line 21
    :cond_1
    invoke-direct {p0, p1, p2, p3}, Lcom/tamsiree/rxui/view/indicator/TIndicator;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public static final synthetic access$getIntermediateSelectedItemPosition$p(Lcom/tamsiree/rxui/view/indicator/TIndicator;)I
    .locals 0

    .line 18
    iget p0, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator;->intermediateSelectedItemPosition:I

    return p0
.end method

.method public static final synthetic access$getOffsetPercent$p(Lcom/tamsiree/rxui/view/indicator/TIndicator;)F
    .locals 0

    .line 18
    iget p0, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator;->offsetPercent:F

    return p0
.end method

.method public static final synthetic access$getRTLPosition(Lcom/tamsiree/rxui/view/indicator/TIndicator;I)I
    .locals 0

    .line 18
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/indicator/TIndicator;->getRTLPosition(I)I

    move-result p0

    return p0
.end method

.method public static final synthetic access$getRecyclerView$p(Lcom/tamsiree/rxui/view/indicator/TIndicator;)Landroidx/recyclerview/widget/RecyclerView;
    .locals 0

    .line 18
    iget-object p0, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    return-object p0
.end method

.method public static final synthetic access$getSelectedItemPosition$p(Lcom/tamsiree/rxui/view/indicator/TIndicator;)I
    .locals 0

    .line 18
    iget p0, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator;->selectedItemPosition:I

    return p0
.end method

.method public static final synthetic access$getVerticalSupport$p(Lcom/tamsiree/rxui/view/indicator/TIndicator;)Z
    .locals 0

    .line 18
    iget-boolean p0, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator;->verticalSupport:Z

    return p0
.end method

.method public static final synthetic access$isRtl(Lcom/tamsiree/rxui/view/indicator/TIndicator;)Z
    .locals 0

    .line 18
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/indicator/TIndicator;->isRtl()Z

    move-result p0

    return p0
.end method

.method public static final synthetic access$setIntermediateSelectedItemPosition$p(Lcom/tamsiree/rxui/view/indicator/TIndicator;I)V
    .locals 0

    .line 18
    iput p1, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator;->intermediateSelectedItemPosition:I

    return-void
.end method

.method public static final synthetic access$setOffsetPercent$p(Lcom/tamsiree/rxui/view/indicator/TIndicator;F)V
    .locals 0

    .line 18
    iput p1, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator;->offsetPercent:F

    return-void
.end method

.method public static final synthetic access$setRecyclerView$p(Lcom/tamsiree/rxui/view/indicator/TIndicator;Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 0

    .line 18
    iput-object p1, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    return-void
.end method

.method public static final synthetic access$setSelectedItemPosition$p(Lcom/tamsiree/rxui/view/indicator/TIndicator;I)V
    .locals 0

    .line 18
    iput p1, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator;->selectedItemPosition:I

    return-void
.end method

.method public static final synthetic access$setVerticalSupport$p(Lcom/tamsiree/rxui/view/indicator/TIndicator;Z)V
    .locals 0

    .line 18
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator;->verticalSupport:Z

    return-void
.end method

.method private final getCalculatedWidth()I
    .locals 2

    .line 243
    iget v0, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator;->dotCount:I

    iget v1, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator;->fadingDotCount:I

    mul-int/lit8 v1, v1, 0x2

    add-int/2addr v0, v1

    add-int/lit8 v0, v0, -0x1

    .line 244
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/indicator/TIndicator;->getDistanceBetweenTheCenterOfTwoDots()I

    move-result v1

    mul-int/2addr v0, v1

    iget v1, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator;->dotRadiusPx:I

    mul-int/lit8 v1, v1, 0x2

    add-int/2addr v0, v1

    return v0
.end method

.method private final getDistanceBetweenTheCenterOfTwoDots()I
    .locals 2

    .line 193
    iget v0, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator;->dotRadiusPx:I

    mul-int/lit8 v0, v0, 0x2

    iget v1, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator;->dotSeparationDistancePx:I

    add-int/2addr v0, v1

    return v0
.end method

.method private final getDotCoordinate(I)F
    .locals 2

    .line 179
    iget v0, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator;->intermediateSelectedItemPosition:I

    sub-int/2addr p1, v0

    invoke-direct {p0}, Lcom/tamsiree/rxui/view/indicator/TIndicator;->getDistanceBetweenTheCenterOfTwoDots()I

    move-result v0

    mul-int/2addr p1, v0

    int-to-float p1, p1

    .line 180
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/indicator/TIndicator;->getDistanceBetweenTheCenterOfTwoDots()I

    move-result v0

    int-to-float v0, v0

    iget v1, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator;->offsetPercent:F

    mul-float/2addr v0, v1

    add-float/2addr p1, v0

    return p1
.end method

.method private final getDotYCoordinate()I
    .locals 1

    .line 188
    iget v0, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator;->selectedDotRadiusPx:I

    return v0
.end method

.method private final getPagerItemCount()I
    .locals 2

    .line 283
    iget-object v0, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    :cond_0
    if-nez v1, :cond_1

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_1
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0

    .line 284
    :cond_2
    iget-object v0, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator;->viewPager:Landroidx/viewpager/widget/ViewPager;

    if-eqz v0, :cond_5

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Landroidx/viewpager/widget/ViewPager;->getAdapter()Landroidx/viewpager/widget/PagerAdapter;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Landroidx/viewpager/widget/PagerAdapter;->getCount()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    :cond_3
    if-nez v1, :cond_4

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_4
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0

    :cond_5
    const/4 v0, 0x0

    return v0
.end method

.method private final getPaint(F)Landroid/graphics/Paint;
    .locals 1

    .line 231
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    invoke-direct {p0}, Lcom/tamsiree/rxui/view/indicator/TIndicator;->getDistanceBetweenTheCenterOfTwoDots()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    int-to-float v0, v0

    cmpg-float p1, p1, v0

    if-gez p1, :cond_0

    iget-object p1, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator;->selectedDotPaint:Landroid/graphics/Paint;

    return-object p1

    .line 232
    :cond_0
    iget-object p1, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator;->dotPaint:Landroid/graphics/Paint;

    return-object p1
.end method

.method private final getRTLPosition(I)I
    .locals 1

    .line 296
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/indicator/TIndicator;->getPagerItemCount()I

    move-result v0

    sub-int/2addr v0, p1

    add-int/lit8 v0, v0, -0x1

    return v0
.end method

.method private final getRadius(F)F
    .locals 3

    .line 208
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    .line 210
    iget v0, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator;->dotCount:I

    int-to-float v0, v0

    const/4 v1, 0x2

    int-to-float v2, v1

    div-float/2addr v0, v2

    invoke-direct {p0}, Lcom/tamsiree/rxui/view/indicator/TIndicator;->getDistanceBetweenTheCenterOfTwoDots()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v0, v2

    .line 212
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/indicator/TIndicator;->getDistanceBetweenTheCenterOfTwoDots()I

    move-result v2

    div-int/2addr v2, v1

    int-to-float v1, v2

    cmpg-float v1, p1, v1

    if-gez v1, :cond_0

    iget p1, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator;->selectedDotRadiusPx:I

    int-to-float p1, p1

    return p1

    :cond_0
    cmpg-float v1, p1, v0

    if-gtz v1, :cond_1

    .line 213
    iget p1, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator;->dotRadiusPx:I

    int-to-float p1, p1

    return p1

    :cond_1
    sub-float/2addr p1, v0

    .line 217
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/indicator/TIndicator;->getCalculatedWidth()I

    move-result v1

    int-to-float v1, v1

    const v2, 0x4000a3d7    # 2.01f

    div-float/2addr v1, v2

    sub-float/2addr v1, v0

    div-float/2addr p1, v1

    .line 218
    iget-object v0, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator;->interpolator:Landroid/view/animation/DecelerateInterpolator;

    const/4 v1, 0x1

    int-to-float v1, v1

    sub-float/2addr v1, p1

    invoke-virtual {v0, v1}, Landroid/view/animation/DecelerateInterpolator;->getInterpolation(F)F

    move-result p1

    iget v0, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator;->dotRadiusPx:I

    int-to-float v0, v0

    mul-float/2addr p1, v0

    return p1
.end method

.method private final isRtl()Z
    .locals 2

    .line 291
    move-object v0, p0

    check-cast v0, Landroid/view/View;

    invoke-static {v0}, Landroidx/core/view/ViewCompat;->getLayoutDirection(Landroid/view/View;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x0

    return v0
.end method


# virtual methods
.method public _$_clearFindViewByIdCache()V
    .locals 1

    iget-object v0, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator;->_$_findViewCache:Ljava/util/HashMap;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    :cond_0
    return-void
.end method

.method public _$_findCachedViewById(I)Landroid/view/View;
    .locals 2

    iget-object v0, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator;->_$_findViewCache:Ljava/util/HashMap;

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator;->_$_findViewCache:Ljava/util/HashMap;

    :cond_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator;->_$_findViewCache:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    if-nez v0, :cond_1

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator;->_$_findViewCache:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v1, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    return-object v0
.end method

.method public final attachToRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 2

    .line 254
    iget-object v0, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator;->viewPager:Landroidx/viewpager/widget/ViewPager;

    if-eqz v0, :cond_0

    move-object v1, p0

    check-cast v1, Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;

    invoke-virtual {v0, v1}, Landroidx/viewpager/widget/ViewPager;->removeOnPageChangeListener(Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;)V

    :cond_0
    const/4 v0, 0x0

    .line 255
    move-object v1, v0

    check-cast v1, Landroidx/viewpager/widget/ViewPager;

    iput-object v0, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator;->viewPager:Landroidx/viewpager/widget/ViewPager;

    .line 257
    iget-object v0, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator;->internalRecyclerScrollListener:Lcom/tamsiree/rxui/view/indicator/TIndicator$InternalRecyclerScrollListener;

    if-eqz v0, :cond_1

    iget-object v1, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v1, :cond_1

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;

    invoke-virtual {v1, v0}, Landroidx/recyclerview/widget/RecyclerView;->removeOnScrollListener(Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;)V

    .line 259
    :cond_1
    iput-object p1, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    .line 260
    new-instance p1, Lcom/tamsiree/rxui/view/indicator/TIndicator$InternalRecyclerScrollListener;

    invoke-direct {p1, p0}, Lcom/tamsiree/rxui/view/indicator/TIndicator$InternalRecyclerScrollListener;-><init>(Lcom/tamsiree/rxui/view/indicator/TIndicator;)V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator;->internalRecyclerScrollListener:Lcom/tamsiree/rxui/view/indicator/TIndicator$InternalRecyclerScrollListener;

    .line 261
    iget-object v0, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v0, :cond_2

    check-cast p1, Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;

    invoke-virtual {v0, p1}, Landroidx/recyclerview/widget/RecyclerView;->addOnScrollListener(Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;)V

    :cond_2
    return-void
.end method

.method public final attachToViewPager(Landroidx/viewpager/widget/ViewPager;)V
    .locals 3

    .line 271
    iget-object v0, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator;->internalRecyclerScrollListener:Lcom/tamsiree/rxui/view/indicator/TIndicator$InternalRecyclerScrollListener;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v1, :cond_0

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;

    invoke-virtual {v1, v0}, Landroidx/recyclerview/widget/RecyclerView;->removeOnScrollListener(Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;)V

    :cond_0
    const/4 v0, 0x0

    .line 272
    move-object v1, v0

    check-cast v1, Landroidx/recyclerview/widget/RecyclerView;

    iput-object v0, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    .line 274
    iget-object v1, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator;->viewPager:Landroidx/viewpager/widget/ViewPager;

    if-eqz v1, :cond_1

    move-object v2, p0

    check-cast v2, Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;

    invoke-virtual {v1, v2}, Landroidx/viewpager/widget/ViewPager;->removeOnPageChangeListener(Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;)V

    .line 276
    :cond_1
    iput-object p1, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator;->viewPager:Landroidx/viewpager/widget/ViewPager;

    if-eqz p1, :cond_2

    .line 277
    move-object v1, p0

    check-cast v1, Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;

    invoke-virtual {p1, v1}, Landroidx/viewpager/widget/ViewPager;->addOnPageChangeListener(Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;)V

    :cond_2
    if-eqz p1, :cond_3

    .line 279
    invoke-virtual {p1}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    :cond_3
    if-nez v0, :cond_4

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_4
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator;->selectedItemPosition:I

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 5

    const-string v0, "canvas"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 140
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    const/4 v0, 0x0

    .line 141
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/indicator/TIndicator;->getPagerItemCount()I

    move-result v1

    invoke-static {v0, v1}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 418
    new-instance v1, Ljava/util/ArrayList;

    const/16 v2, 0xa

    invoke-static {v0, v2}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v1, Ljava/util/Collection;

    .line 419
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    move-object v2, v0

    check-cast v2, Lkotlin/collections/IntIterator;

    invoke-virtual {v2}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v2

    .line 142
    invoke-direct {p0, v2}, Lcom/tamsiree/rxui/view/indicator/TIndicator;->getDotCoordinate(I)F

    move-result v2

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 421
    :cond_0
    check-cast v1, Ljava/util/List;

    check-cast v1, Ljava/lang/Iterable;

    .line 422
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    .line 146
    iget-boolean v2, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator;->verticalSupport:Z

    if-eqz v2, :cond_1

    .line 147
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/indicator/TIndicator;->getDotYCoordinate()I

    move-result v2

    int-to-float v2, v2

    .line 148
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/indicator/TIndicator;->getHeight()I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    int-to-float v3, v3

    add-float/2addr v3, v1

    goto :goto_2

    .line 150
    :cond_1
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/indicator/TIndicator;->getWidth()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    int-to-float v2, v2

    add-float/2addr v2, v1

    .line 151
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/indicator/TIndicator;->getDotYCoordinate()I

    move-result v3

    int-to-float v3, v3

    .line 153
    :goto_2
    invoke-direct {p0, v1}, Lcom/tamsiree/rxui/view/indicator/TIndicator;->getRadius(F)F

    move-result v4

    invoke-direct {p0, v1}, Lcom/tamsiree/rxui/view/indicator/TIndicator;->getPaint(F)Landroid/graphics/Paint;

    move-result-object v1

    invoke-virtual {p1, v2, v3, v4, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto :goto_1

    :cond_2
    return-void
.end method

.method protected onMeasure(II)V
    .locals 0

    .line 166
    iget p1, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator;->selectedDotRadiusPx:I

    mul-int/lit8 p1, p1, 0x2

    .line 167
    iget-boolean p2, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator;->verticalSupport:Z

    if-eqz p2, :cond_0

    .line 168
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/indicator/TIndicator;->getCalculatedWidth()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lcom/tamsiree/rxui/view/indicator/TIndicator;->setMeasuredDimension(II)V

    return-void

    .line 170
    :cond_0
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/indicator/TIndicator;->getCalculatedWidth()I

    move-result p2

    invoke-virtual {p0, p2, p1}, Lcom/tamsiree/rxui/view/indicator/TIndicator;->setMeasuredDimension(II)V

    return-void
.end method

.method public onPageScrollStateChanged(I)V
    .locals 0

    return-void
.end method

.method public onPageScrolled(IFI)V
    .locals 0

    .line 305
    iget-boolean p3, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator;->supportRtl:Z

    if-eqz p3, :cond_0

    invoke-direct {p0}, Lcom/tamsiree/rxui/view/indicator/TIndicator;->isRtl()Z

    move-result p3

    if-eqz p3, :cond_0

    .line 306
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/indicator/TIndicator;->getRTLPosition(I)I

    move-result p1

    iput p1, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator;->intermediateSelectedItemPosition:I

    const/4 p1, 0x1

    int-to-float p1, p1

    mul-float/2addr p2, p1

    .line 307
    iput p2, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator;->offsetPercent:F

    goto :goto_0

    .line 309
    :cond_0
    iput p1, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator;->intermediateSelectedItemPosition:I

    const/4 p1, -0x1

    int-to-float p1, p1

    mul-float/2addr p2, p1

    .line 310
    iput p2, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator;->offsetPercent:F

    .line 312
    :goto_0
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/indicator/TIndicator;->invalidate()V

    return-void
.end method

.method public onPageSelected(I)V
    .locals 1

    .line 316
    iget v0, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator;->selectedItemPosition:I

    iput v0, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator;->intermediateSelectedItemPosition:I

    .line 317
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator;->supportRtl:Z

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/tamsiree/rxui/view/indicator/TIndicator;->isRtl()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 318
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/indicator/TIndicator;->getRTLPosition(I)I

    move-result p1

    .line 317
    :cond_0
    iput p1, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator;->selectedItemPosition:I

    .line 322
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/indicator/TIndicator;->invalidate()V

    return-void
.end method
