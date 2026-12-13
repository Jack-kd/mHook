.class public Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;
.super Landroid/view/View;
.source "ColorPickerView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView$WHEEL_TYPE;
    }
.end annotation


# static fields
.field private static final STROKE_RATIO:F = 2.0f


# instance fields
.field private alpha:F

.field private alphaPatternPaint:Landroid/graphics/Paint;

.field private alphaSlider:Lcom/tamsiree/rxui/view/colorpicker/slider/AlphaSlider;

.field private alphaSliderViewId:I

.field private backgroundColor:I

.field private colorChangedListeners:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/tamsiree/rxui/view/colorpicker/OnColorChangedListener;",
            ">;"
        }
    .end annotation
.end field

.field private colorEdit:Landroid/widget/EditText;

.field private colorPreview:Landroid/widget/LinearLayout;

.field private colorSelection:I

.field private colorTextChange:Landroid/text/TextWatcher;

.field private colorWheel:Landroid/graphics/Bitmap;

.field private colorWheelCanvas:Landroid/graphics/Canvas;

.field private colorWheelFill:Landroid/graphics/Paint;

.field private currentColorCircle:Lcom/tamsiree/rxui/view/colorpicker/ColorCircle;

.field private density:I

.field private initialColor:Ljava/lang/Integer;

.field private initialColors:[Ljava/lang/Integer;

.field private lightness:F

.field private lightnessSlider:Lcom/tamsiree/rxui/view/colorpicker/slider/LightnessSlider;

.field private lightnessSliderViewId:I

.field private listeners:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/tamsiree/rxui/view/colorpicker/OnColorSelectedListener;",
            ">;"
        }
    .end annotation
.end field

.field private pickerTextColor:Ljava/lang/Integer;

.field private renderer:Lcom/tamsiree/rxui/view/colorpicker/renderer/ColorWheelRenderer;

.field private selectorStroke1:Landroid/graphics/Paint;

.field private selectorStroke2:Landroid/graphics/Paint;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 4

    .line 88
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/16 v0, 0xa

    .line 40
    iput v0, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->density:I

    const/high16 v0, 0x3f800000    # 1.0f

    .line 42
    iput v0, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->lightness:F

    .line 43
    iput v0, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->alpha:F

    const/4 v0, 0x0

    .line 44
    iput v0, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->backgroundColor:I

    const/4 v1, 0x5

    .line 46
    new-array v1, v1, [Ljava/lang/Integer;

    const/4 v2, 0x0

    aput-object v2, v1, v0

    const/4 v3, 0x1

    aput-object v2, v1, v3

    const/4 v3, 0x2

    aput-object v2, v1, v3

    const/4 v3, 0x3

    aput-object v2, v1, v3

    const/4 v3, 0x4

    aput-object v2, v1, v3

    iput-object v1, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->initialColors:[Ljava/lang/Integer;

    .line 47
    iput v0, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->colorSelection:I

    .line 50
    invoke-static {}, Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder;->newPaint()Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;->color(I)Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;->build()Landroid/graphics/Paint;

    move-result-object v0

    iput-object v0, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->colorWheelFill:Landroid/graphics/Paint;

    .line 51
    invoke-static {}, Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder;->newPaint()Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;

    move-result-object v0

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;->color(I)Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;->build()Landroid/graphics/Paint;

    move-result-object v0

    iput-object v0, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->selectorStroke1:Landroid/graphics/Paint;

    .line 52
    invoke-static {}, Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder;->newPaint()Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;

    move-result-object v0

    const/high16 v1, -0x1000000

    invoke-virtual {v0, v1}, Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;->color(I)Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;->build()Landroid/graphics/Paint;

    move-result-object v0

    iput-object v0, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->selectorStroke2:Landroid/graphics/Paint;

    .line 53
    invoke-static {}, Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder;->newPaint()Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;->build()Landroid/graphics/Paint;

    move-result-object v0

    iput-object v0, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->alphaPatternPaint:Landroid/graphics/Paint;

    .line 56
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->colorChangedListeners:Ljava/util/ArrayList;

    .line 57
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->listeners:Ljava/util/ArrayList;

    .line 64
    new-instance v0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView$1;

    invoke-direct {v0, p0}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView$1;-><init>(Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;)V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->colorTextChange:Landroid/text/TextWatcher;

    .line 89
    invoke-direct {p0, p1, v2}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->initWith(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 4

    .line 93
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/16 v0, 0xa

    .line 40
    iput v0, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->density:I

    const/high16 v0, 0x3f800000    # 1.0f

    .line 42
    iput v0, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->lightness:F

    .line 43
    iput v0, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->alpha:F

    const/4 v0, 0x0

    .line 44
    iput v0, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->backgroundColor:I

    const/4 v1, 0x5

    .line 46
    new-array v1, v1, [Ljava/lang/Integer;

    const/4 v2, 0x0

    aput-object v2, v1, v0

    const/4 v3, 0x1

    aput-object v2, v1, v3

    const/4 v3, 0x2

    aput-object v2, v1, v3

    const/4 v3, 0x3

    aput-object v2, v1, v3

    const/4 v3, 0x4

    aput-object v2, v1, v3

    iput-object v1, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->initialColors:[Ljava/lang/Integer;

    .line 47
    iput v0, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->colorSelection:I

    .line 50
    invoke-static {}, Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder;->newPaint()Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;->color(I)Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;->build()Landroid/graphics/Paint;

    move-result-object v0

    iput-object v0, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->colorWheelFill:Landroid/graphics/Paint;

    .line 51
    invoke-static {}, Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder;->newPaint()Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;

    move-result-object v0

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;->color(I)Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;->build()Landroid/graphics/Paint;

    move-result-object v0

    iput-object v0, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->selectorStroke1:Landroid/graphics/Paint;

    .line 52
    invoke-static {}, Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder;->newPaint()Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;

    move-result-object v0

    const/high16 v1, -0x1000000

    invoke-virtual {v0, v1}, Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;->color(I)Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;->build()Landroid/graphics/Paint;

    move-result-object v0

    iput-object v0, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->selectorStroke2:Landroid/graphics/Paint;

    .line 53
    invoke-static {}, Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder;->newPaint()Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;->build()Landroid/graphics/Paint;

    move-result-object v0

    iput-object v0, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->alphaPatternPaint:Landroid/graphics/Paint;

    .line 56
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->colorChangedListeners:Ljava/util/ArrayList;

    .line 57
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->listeners:Ljava/util/ArrayList;

    .line 64
    new-instance v0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView$1;

    invoke-direct {v0, p0}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView$1;-><init>(Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;)V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->colorTextChange:Landroid/text/TextWatcher;

    .line 94
    invoke-direct {p0, p1, p2}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->initWith(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 3

    .line 98
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/16 p3, 0xa

    .line 40
    iput p3, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->density:I

    const/high16 p3, 0x3f800000    # 1.0f

    .line 42
    iput p3, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->lightness:F

    .line 43
    iput p3, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->alpha:F

    const/4 p3, 0x0

    .line 44
    iput p3, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->backgroundColor:I

    const/4 v0, 0x5

    .line 46
    new-array v0, v0, [Ljava/lang/Integer;

    const/4 v1, 0x0

    aput-object v1, v0, p3

    const/4 v2, 0x1

    aput-object v1, v0, v2

    const/4 v2, 0x2

    aput-object v1, v0, v2

    const/4 v2, 0x3

    aput-object v1, v0, v2

    const/4 v2, 0x4

    aput-object v1, v0, v2

    iput-object v0, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->initialColors:[Ljava/lang/Integer;

    .line 47
    iput p3, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->colorSelection:I

    .line 50
    invoke-static {}, Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder;->newPaint()Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;

    move-result-object v0

    invoke-virtual {v0, p3}, Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;->color(I)Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;

    move-result-object p3

    invoke-virtual {p3}, Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;->build()Landroid/graphics/Paint;

    move-result-object p3

    iput-object p3, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->colorWheelFill:Landroid/graphics/Paint;

    .line 51
    invoke-static {}, Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder;->newPaint()Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;

    move-result-object p3

    const/4 v0, -0x1

    invoke-virtual {p3, v0}, Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;->color(I)Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;

    move-result-object p3

    invoke-virtual {p3}, Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;->build()Landroid/graphics/Paint;

    move-result-object p3

    iput-object p3, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->selectorStroke1:Landroid/graphics/Paint;

    .line 52
    invoke-static {}, Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder;->newPaint()Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;

    move-result-object p3

    const/high16 v0, -0x1000000

    invoke-virtual {p3, v0}, Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;->color(I)Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;

    move-result-object p3

    invoke-virtual {p3}, Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;->build()Landroid/graphics/Paint;

    move-result-object p3

    iput-object p3, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->selectorStroke2:Landroid/graphics/Paint;

    .line 53
    invoke-static {}, Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder;->newPaint()Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;

    move-result-object p3

    invoke-virtual {p3}, Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;->build()Landroid/graphics/Paint;

    move-result-object p3

    iput-object p3, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->alphaPatternPaint:Landroid/graphics/Paint;

    .line 56
    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    iput-object p3, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->colorChangedListeners:Ljava/util/ArrayList;

    .line 57
    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    iput-object p3, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->listeners:Ljava/util/ArrayList;

    .line 64
    new-instance p3, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView$1;

    invoke-direct {p3, p0}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView$1;-><init>(Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;)V

    iput-object p3, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->colorTextChange:Landroid/text/TextWatcher;

    .line 99
    invoke-direct {p0, p1, p2}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->initWith(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 2

    .line 104
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    const/16 p3, 0xa

    .line 40
    iput p3, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->density:I

    const/high16 p3, 0x3f800000    # 1.0f

    .line 42
    iput p3, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->lightness:F

    .line 43
    iput p3, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->alpha:F

    const/4 p3, 0x0

    .line 44
    iput p3, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->backgroundColor:I

    const/4 p4, 0x5

    .line 46
    new-array p4, p4, [Ljava/lang/Integer;

    const/4 v0, 0x0

    aput-object v0, p4, p3

    const/4 v1, 0x1

    aput-object v0, p4, v1

    const/4 v1, 0x2

    aput-object v0, p4, v1

    const/4 v1, 0x3

    aput-object v0, p4, v1

    const/4 v1, 0x4

    aput-object v0, p4, v1

    iput-object p4, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->initialColors:[Ljava/lang/Integer;

    .line 47
    iput p3, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->colorSelection:I

    .line 50
    invoke-static {}, Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder;->newPaint()Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;

    move-result-object p4

    invoke-virtual {p4, p3}, Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;->color(I)Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;

    move-result-object p3

    invoke-virtual {p3}, Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;->build()Landroid/graphics/Paint;

    move-result-object p3

    iput-object p3, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->colorWheelFill:Landroid/graphics/Paint;

    .line 51
    invoke-static {}, Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder;->newPaint()Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;

    move-result-object p3

    const/4 p4, -0x1

    invoke-virtual {p3, p4}, Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;->color(I)Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;

    move-result-object p3

    invoke-virtual {p3}, Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;->build()Landroid/graphics/Paint;

    move-result-object p3

    iput-object p3, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->selectorStroke1:Landroid/graphics/Paint;

    .line 52
    invoke-static {}, Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder;->newPaint()Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;

    move-result-object p3

    const/high16 p4, -0x1000000

    invoke-virtual {p3, p4}, Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;->color(I)Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;

    move-result-object p3

    invoke-virtual {p3}, Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;->build()Landroid/graphics/Paint;

    move-result-object p3

    iput-object p3, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->selectorStroke2:Landroid/graphics/Paint;

    .line 53
    invoke-static {}, Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder;->newPaint()Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;

    move-result-object p3

    invoke-virtual {p3}, Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;->build()Landroid/graphics/Paint;

    move-result-object p3

    iput-object p3, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->alphaPatternPaint:Landroid/graphics/Paint;

    .line 56
    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    iput-object p3, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->colorChangedListeners:Ljava/util/ArrayList;

    .line 57
    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    iput-object p3, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->listeners:Ljava/util/ArrayList;

    .line 64
    new-instance p3, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView$1;

    invoke-direct {p3, p0}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView$1;-><init>(Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;)V

    iput-object p3, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->colorTextChange:Landroid/text/TextWatcher;

    .line 105
    invoke-direct {p0, p1, p2}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->initWith(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method private drawColorWheel()V
    .locals 6

    .line 177
    iget-object v0, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->colorWheelCanvas:Landroid/graphics/Canvas;

    const/4 v1, 0x0

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->CLEAR:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Canvas;->drawColor(ILandroid/graphics/PorterDuff$Mode;)V

    .line 179
    iget-object v0, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->renderer:Lcom/tamsiree/rxui/view/colorpicker/renderer/ColorWheelRenderer;

    if-nez v0, :cond_0

    return-void

    .line 183
    :cond_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->colorWheelCanvas:Landroid/graphics/Canvas;

    invoke-virtual {v0}, Landroid/graphics/Canvas;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    const v2, 0x40033333    # 2.05f

    sub-float v3, v0, v2

    .line 185
    iget v4, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->density:I

    int-to-float v5, v4

    div-float/2addr v0, v5

    sub-float/2addr v3, v0

    add-int/lit8 v4, v4, -0x1

    int-to-float v0, v4

    div-float v0, v3, v0

    div-float/2addr v0, v1

    .line 188
    iget-object v1, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->renderer:Lcom/tamsiree/rxui/view/colorpicker/renderer/ColorWheelRenderer;

    invoke-interface {v1}, Lcom/tamsiree/rxui/view/colorpicker/renderer/ColorWheelRenderer;->getRenderOption()Lcom/tamsiree/rxui/view/colorpicker/renderer/ColorWheelRenderOption;

    move-result-object v1

    .line 189
    iget v4, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->density:I

    iput v4, v1, Lcom/tamsiree/rxui/view/colorpicker/renderer/ColorWheelRenderOption;->density:I

    .line 190
    iput v3, v1, Lcom/tamsiree/rxui/view/colorpicker/renderer/ColorWheelRenderOption;->maxRadius:F

    .line 191
    iput v0, v1, Lcom/tamsiree/rxui/view/colorpicker/renderer/ColorWheelRenderOption;->cSize:F

    .line 192
    iput v2, v1, Lcom/tamsiree/rxui/view/colorpicker/renderer/ColorWheelRenderOption;->strokeWidth:F

    .line 193
    iget v0, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->alpha:F

    iput v0, v1, Lcom/tamsiree/rxui/view/colorpicker/renderer/ColorWheelRenderOption;->alpha:F

    .line 194
    iget v0, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->lightness:F

    iput v0, v1, Lcom/tamsiree/rxui/view/colorpicker/renderer/ColorWheelRenderOption;->lightness:F

    .line 195
    iget-object v0, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->colorWheelCanvas:Landroid/graphics/Canvas;

    iput-object v0, v1, Lcom/tamsiree/rxui/view/colorpicker/renderer/ColorWheelRenderOption;->targetCanvas:Landroid/graphics/Canvas;

    .line 197
    iget-object v0, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->renderer:Lcom/tamsiree/rxui/view/colorpicker/renderer/ColorWheelRenderer;

    invoke-interface {v0, v1}, Lcom/tamsiree/rxui/view/colorpicker/renderer/ColorWheelRenderer;->initWith(Lcom/tamsiree/rxui/view/colorpicker/renderer/ColorWheelRenderOption;)V

    .line 198
    iget-object v0, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->renderer:Lcom/tamsiree/rxui/view/colorpicker/renderer/ColorWheelRenderer;

    invoke-interface {v0}, Lcom/tamsiree/rxui/view/colorpicker/renderer/ColorWheelRenderer;->draw()V

    return-void
.end method

.method private findNearestByColor(I)Lcom/tamsiree/rxui/view/colorpicker/ColorCircle;
    .locals 24

    const/4 v0, 0x3

    .line 323
    new-array v0, v0, [F

    move/from16 v1, p1

    .line 324
    invoke-static {v1, v0}, Landroid/graphics/Color;->colorToHSV(I[F)V

    const/4 v1, 0x1

    .line 327
    aget v2, v0, v1

    float-to-double v2, v2

    const/4 v4, 0x0

    aget v5, v0, v4

    float-to-double v5, v5

    const-wide v7, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v5, v7

    const-wide v9, 0x4066800000000000L    # 180.0

    div-double/2addr v5, v9

    invoke-static {v5, v6}, Ljava/lang/Math;->cos(D)D

    move-result-wide v5

    mul-double/2addr v2, v5

    .line 328
    aget v5, v0, v1

    float-to-double v5, v5

    aget v0, v0, v4

    float-to-double v11, v0

    mul-double/2addr v11, v7

    div-double/2addr v11, v9

    invoke-static {v11, v12}, Ljava/lang/Math;->sin(D)D

    move-result-wide v11

    mul-double/2addr v5, v11

    move-object/from16 v0, p0

    .line 330
    iget-object v11, v0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->renderer:Lcom/tamsiree/rxui/view/colorpicker/renderer/ColorWheelRenderer;

    invoke-interface {v11}, Lcom/tamsiree/rxui/view/colorpicker/renderer/ColorWheelRenderer;->getColorCircleList()Ljava/util/List;

    move-result-object v11

    invoke-interface {v11}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v11

    const/4 v12, 0x0

    const-wide v13, 0x7fefffffffffffffL    # Double.MAX_VALUE

    :goto_0
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_1

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/tamsiree/rxui/view/colorpicker/ColorCircle;

    .line 331
    invoke-virtual {v15}, Lcom/tamsiree/rxui/view/colorpicker/ColorCircle;->getHsv()[F

    move-result-object v16

    move/from16 p1, v1

    .line 332
    aget v1, v16, p1

    move/from16 v17, v4

    move-wide/from16 v18, v5

    float-to-double v4, v1

    aget v1, v16, v17

    move-wide/from16 v20, v7

    float-to-double v7, v1

    mul-double v7, v7, v20

    div-double/2addr v7, v9

    invoke-static {v7, v8}, Ljava/lang/Math;->cos(D)D

    move-result-wide v6

    mul-double/2addr v4, v6

    .line 333
    aget v1, v16, p1

    float-to-double v6, v1

    aget v1, v16, v17

    move-wide/from16 v22, v9

    float-to-double v9, v1

    mul-double v9, v9, v20

    div-double v9, v9, v22

    invoke-static {v9, v10}, Ljava/lang/Math;->sin(D)D

    move-result-wide v8

    mul-double/2addr v6, v8

    sub-double v4, v2, v4

    sub-double v6, v18, v6

    mul-double/2addr v4, v4

    mul-double/2addr v6, v6

    add-double/2addr v4, v6

    cmpg-double v1, v4, v13

    if-gez v1, :cond_0

    move-wide v13, v4

    move-object v12, v15

    :cond_0
    move/from16 v1, p1

    move/from16 v4, v17

    move-wide/from16 v5, v18

    move-wide/from16 v7, v20

    move-wide/from16 v9, v22

    goto :goto_0

    :cond_1
    return-object v12
.end method

.method private findNearestByPosition(FF)Lcom/tamsiree/rxui/view/colorpicker/ColorCircle;
    .locals 8

    .line 311
    iget-object v0, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->renderer:Lcom/tamsiree/rxui/view/colorpicker/renderer/ColorWheelRenderer;

    invoke-interface {v0}, Lcom/tamsiree/rxui/view/colorpicker/renderer/ColorWheelRenderer;->getColorCircleList()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    const-wide v2, 0x7fefffffffffffffL    # Double.MAX_VALUE

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/tamsiree/rxui/view/colorpicker/ColorCircle;

    .line 312
    invoke-virtual {v4, p1, p2}, Lcom/tamsiree/rxui/view/colorpicker/ColorCircle;->sqDist(FF)D

    move-result-wide v5

    cmpl-double v7, v2, v5

    if-lez v7, :cond_0

    move-object v1, v4

    move-wide v2, v5

    goto :goto_0

    :cond_1
    return-object v1
.end method

.method private initWith(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2

    .line 109
    sget-object v0, Lcom/tamsiree/rxui/R$styleable;->ColorPickerPreference:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 111
    sget p2, Lcom/tamsiree/rxui/R$styleable;->ColorPickerPreference_density:I

    const/16 v0, 0xa

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->density:I

    .line 112
    sget p2, Lcom/tamsiree/rxui/R$styleable;->ColorPickerPreference_initialColor:I

    const/4 v0, -0x1

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    iput-object p2, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->initialColor:Ljava/lang/Integer;

    .line 114
    sget p2, Lcom/tamsiree/rxui/R$styleable;->ColorPickerPreference_pickerColorEditTextColor:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    iput-object p2, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->pickerTextColor:Ljava/lang/Integer;

    .line 116
    sget p2, Lcom/tamsiree/rxui/R$styleable;->ColorPickerPreference_wheelType:I

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    invoke-static {p2}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView$WHEEL_TYPE;->indexOf(I)Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView$WHEEL_TYPE;

    move-result-object p2

    .line 117
    invoke-static {p2}, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorWheelRendererBuilder;->getRenderer(Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView$WHEEL_TYPE;)Lcom/tamsiree/rxui/view/colorpicker/renderer/ColorWheelRenderer;

    move-result-object p2

    .line 119
    sget v1, Lcom/tamsiree/rxui/R$styleable;->ColorPickerPreference_alphaSliderView:I

    invoke-virtual {p1, v1, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v1

    iput v1, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->alphaSliderViewId:I

    .line 120
    sget v1, Lcom/tamsiree/rxui/R$styleable;->ColorPickerPreference_lightnessSliderView:I

    invoke-virtual {p1, v1, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->lightnessSliderViewId:I

    .line 122
    invoke-virtual {p0, p2}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->setRenderer(Lcom/tamsiree/rxui/view/colorpicker/renderer/ColorWheelRenderer;)V

    .line 123
    iget p2, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->density:I

    invoke-virtual {p0, p2}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->setDensity(I)V

    .line 124
    iget-object p2, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->initialColor:Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    const/4 v0, 0x1

    invoke-virtual {p0, p2, v0}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->setInitialColor(IZ)V

    .line 126
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method

.method private setColorPreviewColor(I)V
    .locals 4

    .line 551
    iget-object v0, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->colorPreview:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_3

    iget-object v1, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->initialColors:[Ljava/lang/Integer;

    if-eqz v1, :cond_3

    iget v2, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->colorSelection:I

    array-length v3, v1

    if-gt v2, v3, :cond_3

    aget-object v1, v1, v2

    if-nez v1, :cond_0

    goto :goto_0

    .line 555
    :cond_0
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    if-eqz v0, :cond_3

    .line 556
    iget-object v0, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->colorPreview:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 560
    :cond_1
    iget-object v0, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->colorPreview:Landroid/widget/LinearLayout;

    iget v1, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->colorSelection:I

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 561
    instance-of v1, v0, Landroid/widget/LinearLayout;

    if-nez v1, :cond_2

    goto :goto_0

    .line 564
    :cond_2
    check-cast v0, Landroid/widget/LinearLayout;

    .line 565
    sget v1, Lcom/tamsiree/rxui/R$id;->image_preview:I

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 566
    new-instance v1, Lcom/tamsiree/rxui/view/colorpicker/CircleColorDrawable;

    invoke-direct {v1, p1}, Lcom/tamsiree/rxui/view/colorpicker/CircleColorDrawable;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_3
    :goto_0
    return-void
.end method

.method private setColorText(I)V
    .locals 2

    .line 570
    iget-object v0, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->colorEdit:Landroid/widget/EditText;

    if-nez v0, :cond_0

    return-void

    .line 573
    :cond_0
    iget-object v1, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->alphaSlider:Lcom/tamsiree/rxui/view/colorpicker/slider/AlphaSlider;

    if-eqz v1, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    invoke-static {p1, v1}, Lcom/tamsiree/rxkit/RxImageTool;->getHexString(IZ)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private setColorToSliders(I)V
    .locals 1

    .line 577
    iget-object v0, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->lightnessSlider:Lcom/tamsiree/rxui/view/colorpicker/slider/LightnessSlider;

    if-eqz v0, :cond_0

    .line 578
    invoke-virtual {v0, p1}, Lcom/tamsiree/rxui/view/colorpicker/slider/LightnessSlider;->setColor(I)V

    .line 580
    :cond_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->alphaSlider:Lcom/tamsiree/rxui/view/colorpicker/slider/AlphaSlider;

    if-eqz v0, :cond_1

    .line 581
    invoke-virtual {v0, p1}, Lcom/tamsiree/rxui/view/colorpicker/slider/AlphaSlider;->setColor(I)V

    :cond_1
    return-void
.end method

.method private setHighlightedColor(I)V
    .locals 5

    .line 531
    iget-object v0, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->colorPreview:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    if-eqz v0, :cond_3

    .line 532
    iget-object v1, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->colorPreview:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_2

    :cond_0
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_3

    .line 537
    iget-object v3, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->colorPreview:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 538
    instance-of v4, v3, Landroid/widget/LinearLayout;

    if-nez v4, :cond_1

    goto :goto_1

    .line 541
    :cond_1
    check-cast v3, Landroid/widget/LinearLayout;

    if-ne v2, p1, :cond_2

    const/4 v4, -0x1

    .line 543
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    goto :goto_1

    .line 545
    :cond_2
    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    :goto_2
    return-void
.end method

.method private updateColorWheel()V
    .locals 2

    .line 158
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->getMeasuredWidth()I

    move-result v0

    .line 159
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->getMeasuredHeight()I

    move-result v1

    if-ge v1, v0, :cond_0

    move v0, v1

    :cond_0
    if-gtz v0, :cond_1

    return-void

    .line 167
    :cond_1
    iget-object v1, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->colorWheel:Landroid/graphics/Bitmap;

    if-nez v1, :cond_2

    .line 168
    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v0, v1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->colorWheel:Landroid/graphics/Bitmap;

    .line 169
    new-instance v0, Landroid/graphics/Canvas;

    iget-object v1, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->colorWheel:Landroid/graphics/Bitmap;

    invoke-direct {v0, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->colorWheelCanvas:Landroid/graphics/Canvas;

    .line 170
    iget-object v0, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->alphaPatternPaint:Landroid/graphics/Paint;

    const/16 v1, 0x8

    invoke-static {v1}, Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder;->createAlphaPatternShader(I)Landroid/graphics/Shader;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 172
    :cond_2
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->drawColorWheel()V

    .line 173
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->invalidate()V

    return-void
.end method


# virtual methods
.method public addOnColorChangedListener(Lcom/tamsiree/rxui/view/colorpicker/OnColorChangedListener;)V
    .locals 1

    .line 440
    iget-object v0, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->colorChangedListeners:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public addOnColorSelectedListener(Lcom/tamsiree/rxui/view/colorpicker/OnColorSelectedListener;)V
    .locals 1

    .line 444
    iget-object v0, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->listeners:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method protected callOnColorChangedListeners(II)V
    .locals 1

    .line 276
    iget-object v0, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->colorChangedListeners:Ljava/util/ArrayList;

    if-eqz v0, :cond_0

    if-eq p1, p2, :cond_0

    .line 277
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/tamsiree/rxui/view/colorpicker/OnColorChangedListener;

    .line 279
    :try_start_0
    invoke-interface {v0, p2}, Lcom/tamsiree/rxui/view/colorpicker/OnColorChangedListener;->onColorChanged(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 281
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public getAllColors()[Ljava/lang/Integer;
    .locals 1

    .line 368
    iget-object v0, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->initialColors:[Ljava/lang/Integer;

    return-object v0
.end method

.method public getSelectedColor()I
    .locals 2

    .line 348
    iget-object v0, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->currentColorCircle:Lcom/tamsiree/rxui/view/colorpicker/ColorCircle;

    if-eqz v0, :cond_0

    .line 349
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/colorpicker/ColorCircle;->getColor()I

    move-result v0

    iget v1, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->lightness:F

    invoke-static {v0, v1}, Lcom/tamsiree/rxkit/RxImageTool;->colorAtLightness(IF)I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 351
    :goto_0
    iget v1, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->alpha:F

    invoke-static {v1, v0}, Lcom/tamsiree/rxkit/RxImageTool;->adjustAlpha(FI)I

    move-result v0

    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 5

    .line 289
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 290
    iget v0, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->backgroundColor:I

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 291
    iget-object v0, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->colorWheel:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 292
    invoke-virtual {p1, v0, v2, v2, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 294
    :cond_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->currentColorCircle:Lcom/tamsiree/rxui/view/colorpicker/ColorCircle;

    if-eqz v0, :cond_1

    .line 295
    invoke-virtual {p1}, Landroid/graphics/Canvas;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    const v2, 0x40033333    # 2.05f

    sub-float/2addr v0, v2

    .line 296
    iget v2, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->density:I

    int-to-float v2, v2

    div-float/2addr v0, v2

    div-float/2addr v0, v1

    .line 297
    iget-object v2, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->colorWheelFill:Landroid/graphics/Paint;

    iget-object v3, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->currentColorCircle:Lcom/tamsiree/rxui/view/colorpicker/ColorCircle;

    iget v4, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->lightness:F

    invoke-virtual {v3, v4}, Lcom/tamsiree/rxui/view/colorpicker/ColorCircle;->getHsvWithLightness(F)[F

    move-result-object v3

    invoke-static {v3}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 298
    iget-object v2, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->colorWheelFill:Landroid/graphics/Paint;

    iget v3, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->alpha:F

    const/high16 v4, 0x437f0000    # 255.0f

    mul-float/2addr v3, v4

    float-to-int v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 299
    iget-object v2, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->currentColorCircle:Lcom/tamsiree/rxui/view/colorpicker/ColorCircle;

    invoke-virtual {v2}, Lcom/tamsiree/rxui/view/colorpicker/ColorCircle;->getX()F

    move-result v2

    iget-object v3, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->currentColorCircle:Lcom/tamsiree/rxui/view/colorpicker/ColorCircle;

    invoke-virtual {v3}, Lcom/tamsiree/rxui/view/colorpicker/ColorCircle;->getY()F

    move-result v3

    mul-float/2addr v1, v0

    iget-object v4, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->selectorStroke1:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v3, v1, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 300
    iget-object v1, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->currentColorCircle:Lcom/tamsiree/rxui/view/colorpicker/ColorCircle;

    invoke-virtual {v1}, Lcom/tamsiree/rxui/view/colorpicker/ColorCircle;->getX()F

    move-result v1

    iget-object v2, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->currentColorCircle:Lcom/tamsiree/rxui/view/colorpicker/ColorCircle;

    invoke-virtual {v2}, Lcom/tamsiree/rxui/view/colorpicker/ColorCircle;->getY()F

    move-result v2

    const/high16 v3, 0x3fc00000    # 1.5f

    mul-float/2addr v3, v0

    iget-object v4, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->selectorStroke2:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 302
    iget-object v1, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->currentColorCircle:Lcom/tamsiree/rxui/view/colorpicker/ColorCircle;

    invoke-virtual {v1}, Lcom/tamsiree/rxui/view/colorpicker/ColorCircle;->getX()F

    move-result v1

    iget-object v2, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->currentColorCircle:Lcom/tamsiree/rxui/view/colorpicker/ColorCircle;

    invoke-virtual {v2}, Lcom/tamsiree/rxui/view/colorpicker/ColorCircle;->getY()F

    move-result v2

    iget-object v3, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->alphaPatternPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v0, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 303
    iget-object v1, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->currentColorCircle:Lcom/tamsiree/rxui/view/colorpicker/ColorCircle;

    invoke-virtual {v1}, Lcom/tamsiree/rxui/view/colorpicker/ColorCircle;->getX()F

    move-result v1

    iget-object v2, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->currentColorCircle:Lcom/tamsiree/rxui/view/colorpicker/ColorCircle;

    invoke-virtual {v2}, Lcom/tamsiree/rxui/view/colorpicker/ColorCircle;->getY()F

    move-result v2

    iget-object v3, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->colorWheelFill:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v0, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :cond_1
    return-void
.end method

.method protected onLayout(ZIIII)V
    .locals 0

    .line 138
    invoke-super/range {p0 .. p5}, Landroid/view/View;->onLayout(ZIIII)V

    move-object p1, p0

    .line 140
    iget p2, p1, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->alphaSliderViewId:I

    if-eqz p2, :cond_0

    .line 141
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->getRootView()Landroid/view/View;

    move-result-object p2

    iget p3, p1, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->alphaSliderViewId:I

    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/tamsiree/rxui/view/colorpicker/slider/AlphaSlider;

    invoke-virtual {p0, p2}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->setAlphaSlider(Lcom/tamsiree/rxui/view/colorpicker/slider/AlphaSlider;)V

    .line 143
    :cond_0
    iget p2, p1, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->lightnessSliderViewId:I

    if-eqz p2, :cond_1

    .line 144
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->getRootView()Landroid/view/View;

    move-result-object p2

    iget p3, p1, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->lightnessSliderViewId:I

    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/tamsiree/rxui/view/colorpicker/slider/LightnessSlider;

    invoke-virtual {p0, p2}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->setLightnessSlider(Lcom/tamsiree/rxui/view/colorpicker/slider/LightnessSlider;)V

    .line 147
    :cond_1
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->updateColorWheel()V

    .line 148
    iget-object p2, p1, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->initialColor:Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-direct {p0, p2}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->findNearestByColor(I)Lcom/tamsiree/rxui/view/colorpicker/ColorCircle;

    move-result-object p2

    iput-object p2, p1, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->currentColorCircle:Lcom/tamsiree/rxui/view/colorpicker/ColorCircle;

    return-void
.end method

.method protected onMeasure(II)V
    .locals 6

    .line 203
    invoke-super {p0, p1, p2}, Landroid/view/View;->onMeasure(II)V

    .line 204
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    const/4 v2, 0x0

    const/high16 v3, -0x80000000

    if-eq v0, v3, :cond_2

    if-eqz v0, :cond_1

    if-eq v0, v1, :cond_0

    move v4, v2

    goto :goto_0

    .line 214
    :cond_0
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v4

    goto :goto_0

    :cond_1
    move v4, p1

    goto :goto_0

    .line 211
    :cond_2
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v4

    .line 220
    :goto_0
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v5

    if-nez v5, :cond_3

    goto :goto_1

    :cond_3
    if-ne v5, v3, :cond_4

    .line 225
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    goto :goto_1

    :cond_4
    if-ne v0, v1, :cond_5

    .line 227
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    goto :goto_1

    :cond_5
    move p1, v2

    :goto_1
    if-ge p1, v4, :cond_6

    move v4, p1

    .line 233
    :cond_6
    invoke-virtual {p0, v4, v4}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->setMeasuredDimension(II)V

    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 153
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    .line 154
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->updateColorWheel()V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 3

    .line 238
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_2

    if-eq v0, v1, :cond_0

    const/4 v2, 0x2

    if-eq v0, v2, :cond_2

    goto :goto_1

    .line 253
    :cond_0
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->getSelectedColor()I

    move-result p1

    .line 254
    iget-object v0, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->listeners:Ljava/util/ArrayList;

    if-eqz v0, :cond_1

    .line 255
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/tamsiree/rxui/view/colorpicker/OnColorSelectedListener;

    .line 257
    :try_start_0
    invoke-interface {v2, p1}, Lcom/tamsiree/rxui/view/colorpicker/OnColorSelectedListener;->onColorSelected(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v2

    .line 259
    invoke-virtual {v2}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_0

    .line 263
    :cond_1
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->setColorToSliders(I)V

    .line 264
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->setColorText(I)V

    .line 265
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->setColorPreviewColor(I)V

    .line 266
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->invalidate()V

    goto :goto_1

    .line 241
    :cond_2
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->getSelectedColor()I

    move-result v0

    .line 242
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-direct {p0, v2, p1}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->findNearestByPosition(FF)Lcom/tamsiree/rxui/view/colorpicker/ColorCircle;

    move-result-object p1

    iput-object p1, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->currentColorCircle:Lcom/tamsiree/rxui/view/colorpicker/ColorCircle;

    .line 243
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->getSelectedColor()I

    move-result p1

    .line 245
    invoke-virtual {p0, v0, p1}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->callOnColorChangedListeners(II)V

    .line 247
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->initialColor:Ljava/lang/Integer;

    .line 248
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->setColorToSliders(I)V

    .line 249
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->invalidate()V

    :goto_1
    return v1
.end method

.method public onWindowFocusChanged(Z)V
    .locals 0

    .line 131
    invoke-super {p0, p1}, Landroid/view/View;->onWindowFocusChanged(Z)V

    .line 132
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->updateColorWheel()V

    .line 133
    iget-object p1, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->initialColor:Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->findNearestByColor(I)Lcom/tamsiree/rxui/view/colorpicker/ColorCircle;

    move-result-object p1

    iput-object p1, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->currentColorCircle:Lcom/tamsiree/rxui/view/colorpicker/ColorCircle;

    return-void
.end method

.method public setAlphaSlider(Lcom/tamsiree/rxui/view/colorpicker/slider/AlphaSlider;)V
    .locals 1

    .line 456
    iput-object p1, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->alphaSlider:Lcom/tamsiree/rxui/view/colorpicker/slider/AlphaSlider;

    if-eqz p1, :cond_0

    .line 458
    invoke-virtual {p1, p0}, Lcom/tamsiree/rxui/view/colorpicker/slider/AlphaSlider;->setColorPicker(Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;)V

    .line 459
    iget-object p1, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->alphaSlider:Lcom/tamsiree/rxui/view/colorpicker/slider/AlphaSlider;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->getSelectedColor()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/tamsiree/rxui/view/colorpicker/slider/AlphaSlider;->setColor(I)V

    :cond_0
    return-void
.end method

.method public setAlphaValue(F)V
    .locals 3

    .line 422
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->getSelectedColor()I

    move-result v0

    .line 424
    iput p1, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->alpha:F

    .line 425
    invoke-static {p1}, Lcom/tamsiree/rxkit/RxImageTool;->alphaValueAsInt(F)I

    move-result p1

    iget-object v1, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->currentColorCircle:Lcom/tamsiree/rxui/view/colorpicker/ColorCircle;

    iget v2, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->lightness:F

    invoke-virtual {v1, v2}, Lcom/tamsiree/rxui/view/colorpicker/ColorCircle;->getHsvWithLightness(F)[F

    move-result-object v1

    invoke-static {p1, v1}, Landroid/graphics/Color;->HSVToColor(I[F)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->initialColor:Ljava/lang/Integer;

    .line 426
    iget-object v1, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->colorEdit:Landroid/widget/EditText;

    if-eqz v1, :cond_1

    .line 427
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iget-object v2, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->alphaSlider:Lcom/tamsiree/rxui/view/colorpicker/slider/AlphaSlider;

    if-eqz v2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    invoke-static {p1, v2}, Lcom/tamsiree/rxkit/RxImageTool;->getHexString(IZ)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 429
    :cond_1
    iget-object p1, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->lightnessSlider:Lcom/tamsiree/rxui/view/colorpicker/slider/LightnessSlider;

    if-eqz p1, :cond_2

    iget-object v1, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->initialColor:Ljava/lang/Integer;

    if-eqz v1, :cond_2

    .line 430
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {p1, v1}, Lcom/tamsiree/rxui/view/colorpicker/slider/LightnessSlider;->setColor(I)V

    .line 433
    :cond_2
    iget-object p1, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->initialColor:Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0, v0, p1}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->callOnColorChangedListeners(II)V

    .line 435
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->updateColorWheel()V

    .line 436
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->invalidate()V

    return-void
.end method

.method public setColor(IZ)V
    .locals 0

    .line 416
    invoke-virtual {p0, p1, p2}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->setInitialColor(IZ)V

    .line 417
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->updateColorWheel()V

    .line 418
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->invalidate()V

    return-void
.end method

.method public setColorEdit(Landroid/widget/EditText;)V
    .locals 1

    .line 464
    iput-object p1, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->colorEdit:Landroid/widget/EditText;

    if-eqz p1, :cond_0

    const/4 v0, 0x0

    .line 466
    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setVisibility(I)V

    .line 467
    iget-object p1, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->colorEdit:Landroid/widget/EditText;

    iget-object v0, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->colorTextChange:Landroid/text/TextWatcher;

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 468
    iget-object p1, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->pickerTextColor:Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->setColorEditTextColor(I)V

    :cond_0
    return-void
.end method

.method public setColorEditTextColor(I)V
    .locals 1

    .line 473
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->pickerTextColor:Ljava/lang/Integer;

    .line 474
    iget-object v0, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->colorEdit:Landroid/widget/EditText;

    if-eqz v0, :cond_0

    .line 475
    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setTextColor(I)V

    :cond_0
    return-void
.end method

.method public setColorPreview(Landroid/widget/LinearLayout;Ljava/lang/Integer;)V
    .locals 4

    if-nez p1, :cond_0

    goto :goto_2

    .line 493
    :cond_0
    iput-object p1, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->colorPreview:Landroid/widget/LinearLayout;

    const/4 v0, 0x0

    if-nez p2, :cond_1

    .line 495
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    .line 497
    :cond_1
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v1

    if-eqz v1, :cond_5

    .line 498
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_2

    :cond_2
    :goto_0
    if-ge v0, v1, :cond_5

    .line 503
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 504
    instance-of v3, v2, Landroid/widget/LinearLayout;

    if-nez v3, :cond_3

    goto :goto_1

    .line 507
    :cond_3
    check-cast v2, Landroid/widget/LinearLayout;

    .line 508
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-ne v0, v3, :cond_4

    const/4 v3, -0x1

    .line 509
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 511
    :cond_4
    sget v3, Lcom/tamsiree/rxui/R$id;->image_preview:I

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    const/4 v3, 0x1

    .line 512
    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setClickable(Z)V

    .line 513
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    .line 514
    new-instance v3, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView$2;

    invoke-direct {v3, p0}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView$2;-><init>(Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;)V

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_5
    :goto_2
    return-void
.end method

.method public setDensity(I)V
    .locals 1

    const/4 v0, 0x2

    .line 480
    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->density:I

    .line 481
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->invalidate()V

    return-void
.end method

.method public setInitialColor(IZ)V
    .locals 3

    const/4 v0, 0x3

    .line 382
    new-array v0, v0, [F

    .line 383
    invoke-static {p1, v0}, Landroid/graphics/Color;->colorToHSV(I[F)V

    .line 385
    invoke-static {p1}, Lcom/tamsiree/rxkit/RxImageTool;->getAlphaPercent(I)F

    move-result v1

    iput v1, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->alpha:F

    const/4 v1, 0x2

    .line 386
    aget v0, v0, v1

    iput v0, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->lightness:F

    .line 387
    iget-object v0, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->initialColors:[Ljava/lang/Integer;

    iget v1, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->colorSelection:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v0, v1

    .line 388
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->initialColor:Ljava/lang/Integer;

    .line 389
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->setColorPreviewColor(I)V

    .line 390
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->setColorToSliders(I)V

    .line 391
    iget-object v0, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->colorEdit:Landroid/widget/EditText;

    if-eqz v0, :cond_0

    if-eqz p2, :cond_0

    .line 392
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->setColorText(I)V

    .line 394
    :cond_0
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->findNearestByColor(I)Lcom/tamsiree/rxui/view/colorpicker/ColorCircle;

    move-result-object p1

    iput-object p1, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->currentColorCircle:Lcom/tamsiree/rxui/view/colorpicker/ColorCircle;

    return-void
.end method

.method public setInitialColors([Ljava/lang/Integer;I)V
    .locals 0

    .line 372
    iput-object p1, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->initialColors:[Ljava/lang/Integer;

    .line 373
    iput p2, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->colorSelection:I

    .line 374
    aget-object p1, p1, p2

    if-nez p1, :cond_0

    const/4 p1, -0x1

    .line 376
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    .line 378
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    const/4 p2, 0x1

    invoke-virtual {p0, p1, p2}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->setInitialColor(IZ)V

    return-void
.end method

.method public setLightness(F)V
    .locals 3

    .line 398
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->getSelectedColor()I

    move-result v0

    .line 400
    iput p1, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->lightness:F

    .line 401
    iget v1, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->alpha:F

    invoke-static {v1}, Lcom/tamsiree/rxkit/RxImageTool;->alphaValueAsInt(F)I

    move-result v1

    iget-object v2, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->currentColorCircle:Lcom/tamsiree/rxui/view/colorpicker/ColorCircle;

    invoke-virtual {v2, p1}, Lcom/tamsiree/rxui/view/colorpicker/ColorCircle;->getHsvWithLightness(F)[F

    move-result-object p1

    invoke-static {v1, p1}, Landroid/graphics/Color;->HSVToColor(I[F)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->initialColor:Ljava/lang/Integer;

    .line 402
    iget-object v1, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->colorEdit:Landroid/widget/EditText;

    if-eqz v1, :cond_1

    .line 403
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iget-object v2, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->alphaSlider:Lcom/tamsiree/rxui/view/colorpicker/slider/AlphaSlider;

    if-eqz v2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    invoke-static {p1, v2}, Lcom/tamsiree/rxkit/RxImageTool;->getHexString(IZ)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 405
    :cond_1
    iget-object p1, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->alphaSlider:Lcom/tamsiree/rxui/view/colorpicker/slider/AlphaSlider;

    if-eqz p1, :cond_2

    iget-object v1, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->initialColor:Ljava/lang/Integer;

    if-eqz v1, :cond_2

    .line 406
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {p1, v1}, Lcom/tamsiree/rxui/view/colorpicker/slider/AlphaSlider;->setColor(I)V

    .line 409
    :cond_2
    iget-object p1, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->initialColor:Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0, v0, p1}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->callOnColorChangedListeners(II)V

    .line 411
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->updateColorWheel()V

    .line 412
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->invalidate()V

    return-void
.end method

.method public setLightnessSlider(Lcom/tamsiree/rxui/view/colorpicker/slider/LightnessSlider;)V
    .locals 1

    .line 448
    iput-object p1, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->lightnessSlider:Lcom/tamsiree/rxui/view/colorpicker/slider/LightnessSlider;

    if-eqz p1, :cond_0

    .line 450
    invoke-virtual {p1, p0}, Lcom/tamsiree/rxui/view/colorpicker/slider/LightnessSlider;->setColorPicker(Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;)V

    .line 451
    iget-object p1, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->lightnessSlider:Lcom/tamsiree/rxui/view/colorpicker/slider/LightnessSlider;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->getSelectedColor()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/tamsiree/rxui/view/colorpicker/slider/LightnessSlider;->setColor(I)V

    :cond_0
    return-void
.end method

.method public setRenderer(Lcom/tamsiree/rxui/view/colorpicker/renderer/ColorWheelRenderer;)V
    .locals 0

    .line 485
    iput-object p1, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->renderer:Lcom/tamsiree/rxui/view/colorpicker/renderer/ColorWheelRenderer;

    .line 486
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->invalidate()V

    return-void
.end method

.method public setSelectedColor(I)V
    .locals 1

    .line 355
    iget-object v0, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->initialColors:[Ljava/lang/Integer;

    if-eqz v0, :cond_2

    array-length v0, v0

    if-ge v0, p1, :cond_0

    goto :goto_0

    .line 358
    :cond_0
    iput p1, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->colorSelection:I

    .line 359
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->setHighlightedColor(I)V

    .line 360
    iget-object v0, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->initialColors:[Ljava/lang/Integer;

    aget-object p1, v0, p1

    if-nez p1, :cond_1

    goto :goto_0

    .line 364
    :cond_1
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->setColor(IZ)V

    :cond_2
    :goto_0
    return-void
.end method
