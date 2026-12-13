.class public Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;
.super Ljava/lang/Object;
.source "ColorPickerDialogBuilder.java"


# instance fields
.field private alphaSlider:Lcom/tamsiree/rxui/view/colorpicker/slider/AlphaSlider;

.field private builder:Landroidx/appcompat/app/AlertDialog$Builder;

.field private colorEdit:Landroid/widget/EditText;

.field private colorPickerView:Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;

.field private colorPreview:Landroid/widget/LinearLayout;

.field private defaultMargin:I

.field private initialColor:[Ljava/lang/Integer;

.field private isAlphaSliderEnabled:Z

.field private isColorEditEnabled:Z

.field private isLightnessSliderEnabled:Z

.field private isPreviewEnabled:Z

.field private lightnessSlider:Lcom/tamsiree/rxui/view/colorpicker/slider/LightnessSlider;

.field private pickerContainer:Landroid/widget/LinearLayout;

.field private pickerCount:I


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 49
    invoke-direct {p0, p1, v0}, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;-><init>(Landroid/content/Context;I)V

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;I)V
    .locals 5

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 40
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->isLightnessSliderEnabled:Z

    .line 41
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->isAlphaSliderEnabled:Z

    const/4 v1, 0x0

    .line 42
    iput-boolean v1, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->isColorEditEnabled:Z

    .line 43
    iput-boolean v1, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->isPreviewEnabled:Z

    .line 44
    iput v0, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->pickerCount:I

    .line 45
    iput v1, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->defaultMargin:I

    const/4 v2, 0x5

    .line 46
    new-array v2, v2, [Ljava/lang/Integer;

    const/4 v3, 0x0

    aput-object v3, v2, v1

    aput-object v3, v2, v0

    const/4 v4, 0x2

    aput-object v3, v2, v4

    const/4 v4, 0x3

    aput-object v3, v2, v4

    const/4 v4, 0x4

    aput-object v3, v2, v4

    iput-object v2, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->initialColor:[Ljava/lang/Integer;

    .line 53
    sget v2, Lcom/tamsiree/rxui/R$dimen;->default_slider_margin:I

    invoke-static {p1, v2}, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->getDimensionAsPx(Landroid/content/Context;I)I

    move-result v2

    iput v2, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->defaultMargin:I

    .line 54
    sget v2, Lcom/tamsiree/rxui/R$dimen;->default_slider_margin_btw_title:I

    invoke-static {p1, v2}, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->getDimensionAsPx(Landroid/content/Context;I)I

    move-result v2

    .line 56
    new-instance v3, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-direct {v3, p1, p2}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    iput-object v3, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    .line 57
    new-instance p2, Landroid/widget/LinearLayout;

    invoke-direct {p2, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->pickerContainer:Landroid/widget/LinearLayout;

    .line 58
    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 59
    iget-object p2, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->pickerContainer:Landroid/widget/LinearLayout;

    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 60
    iget-object p2, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->pickerContainer:Landroid/widget/LinearLayout;

    iget v0, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->defaultMargin:I

    invoke-virtual {p2, v0, v2, v0, v0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 62
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v0, -0x1

    invoke-direct {p2, v0, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v0, 0x3f800000    # 1.0f

    .line 63
    iput v0, p2, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 64
    new-instance v0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;

    invoke-direct {v0, p1}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->colorPickerView:Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;

    .line 66
    iget-object p1, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->pickerContainer:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 68
    iget-object p1, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    iget-object p2, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->pickerContainer:Landroid/widget/LinearLayout;

    invoke-virtual {p1, p2}, Landroidx/appcompat/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroidx/appcompat/app/AlertDialog$Builder;

    return-void
.end method

.method static synthetic access$000(Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;Landroid/content/DialogInterface;Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerClickListener;)V
    .locals 0

    .line 31
    invoke-direct {p0, p1, p2}, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->positiveButtonOnClick(Landroid/content/DialogInterface;Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerClickListener;)V

    return-void
.end method

.method private static getDimensionAsPx(Landroid/content/Context;I)I
    .locals 0

    .line 80
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p0

    const/high16 p1, 0x3f000000    # 0.5f

    add-float/2addr p0, p1

    float-to-int p0, p0

    return p0
.end method

.method private getStartColor([Ljava/lang/Integer;)I
    .locals 1

    .line 287
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->getStartOffset([Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 p1, -0x1

    return p1

    .line 288
    :cond_0
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    aget-object p1, p1, v0

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1
.end method

.method private getStartOffset([Ljava/lang/Integer;)Ljava/lang/Integer;
    .locals 3

    const/4 v0, 0x0

    .line 276
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 277
    :goto_0
    array-length v2, p1

    if-ge v0, v2, :cond_1

    .line 278
    aget-object v2, p1, v0

    if-nez v2, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    .line 281
    div-int/lit8 v1, v0, 0x2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    goto :goto_0

    :cond_1
    :goto_1
    return-object v1
.end method

.method private positiveButtonOnClick(Landroid/content/DialogInterface;Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerClickListener;)V
    .locals 2

    .line 292
    iget-object v0, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->colorPickerView:Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->getSelectedColor()I

    move-result v0

    .line 293
    iget-object v1, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->colorPickerView:Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;

    invoke-virtual {v1}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->getAllColors()[Ljava/lang/Integer;

    move-result-object v1

    .line 294
    invoke-interface {p2, p1, v0, v1}, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerClickListener;->onClick(Landroid/content/DialogInterface;I[Ljava/lang/Integer;)V

    return-void
.end method

.method public static with(Landroid/content/Context;)Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;
    .locals 1

    .line 72
    new-instance v0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;

    invoke-direct {v0, p0}, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;-><init>(Landroid/content/Context;)V

    return-object v0
.end method

.method public static with(Landroid/content/Context;I)Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;
    .locals 1

    .line 76
    new-instance v0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;

    invoke-direct {v0, p0, p1}, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;-><init>(Landroid/content/Context;I)V

    return-object v0
.end method


# virtual methods
.method public alphaSliderOnly()Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;
    .locals 1

    const/4 v0, 0x0

    .line 163
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->isLightnessSliderEnabled:Z

    const/4 v0, 0x1

    .line 164
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->isAlphaSliderEnabled:Z

    return-object p0
.end method

.method public build()Landroidx/appcompat/app/AlertDialog;
    .locals 10

    .line 214
    iget-object v0, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog$Builder;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 215
    iget-object v1, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->colorPickerView:Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;

    iget-object v2, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->initialColor:[Ljava/lang/Integer;

    invoke-direct {p0, v2}, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->getStartOffset([Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {v1, v2, v3}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->setInitialColors([Ljava/lang/Integer;I)V

    .line 217
    iget-boolean v1, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->isLightnessSliderEnabled:Z

    const/4 v2, -0x1

    if-eqz v1, :cond_0

    .line 218
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    sget v3, Lcom/tamsiree/rxui/R$dimen;->default_slider_height:I

    invoke-static {v0, v3}, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->getDimensionAsPx(Landroid/content/Context;I)I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 219
    new-instance v3, Lcom/tamsiree/rxui/view/colorpicker/slider/LightnessSlider;

    invoke-direct {v3, v0}, Lcom/tamsiree/rxui/view/colorpicker/slider/LightnessSlider;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->lightnessSlider:Lcom/tamsiree/rxui/view/colorpicker/slider/LightnessSlider;

    .line 220
    invoke-virtual {v3, v1}, Lcom/tamsiree/rxui/view/colorpicker/slider/LightnessSlider;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 221
    iget-object v1, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->pickerContainer:Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->lightnessSlider:Lcom/tamsiree/rxui/view/colorpicker/slider/LightnessSlider;

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 222
    iget-object v1, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->colorPickerView:Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;

    iget-object v3, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->lightnessSlider:Lcom/tamsiree/rxui/view/colorpicker/slider/LightnessSlider;

    invoke-virtual {v1, v3}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->setLightnessSlider(Lcom/tamsiree/rxui/view/colorpicker/slider/LightnessSlider;)V

    .line 223
    iget-object v1, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->lightnessSlider:Lcom/tamsiree/rxui/view/colorpicker/slider/LightnessSlider;

    iget-object v3, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->initialColor:[Ljava/lang/Integer;

    invoke-direct {p0, v3}, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->getStartColor([Ljava/lang/Integer;)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/tamsiree/rxui/view/colorpicker/slider/LightnessSlider;->setColor(I)V

    .line 225
    :cond_0
    iget-boolean v1, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->isAlphaSliderEnabled:Z

    if-eqz v1, :cond_1

    .line 226
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    sget v3, Lcom/tamsiree/rxui/R$dimen;->default_slider_height:I

    invoke-static {v0, v3}, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->getDimensionAsPx(Landroid/content/Context;I)I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 227
    new-instance v3, Lcom/tamsiree/rxui/view/colorpicker/slider/AlphaSlider;

    invoke-direct {v3, v0}, Lcom/tamsiree/rxui/view/colorpicker/slider/AlphaSlider;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->alphaSlider:Lcom/tamsiree/rxui/view/colorpicker/slider/AlphaSlider;

    .line 228
    invoke-virtual {v3, v1}, Lcom/tamsiree/rxui/view/colorpicker/slider/AlphaSlider;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 229
    iget-object v1, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->pickerContainer:Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->alphaSlider:Lcom/tamsiree/rxui/view/colorpicker/slider/AlphaSlider;

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 230
    iget-object v1, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->colorPickerView:Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;

    iget-object v3, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->alphaSlider:Lcom/tamsiree/rxui/view/colorpicker/slider/AlphaSlider;

    invoke-virtual {v1, v3}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->setAlphaSlider(Lcom/tamsiree/rxui/view/colorpicker/slider/AlphaSlider;)V

    .line 231
    iget-object v1, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->alphaSlider:Lcom/tamsiree/rxui/view/colorpicker/slider/AlphaSlider;

    iget-object v3, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->initialColor:[Ljava/lang/Integer;

    invoke-direct {p0, v3}, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->getStartColor([Ljava/lang/Integer;)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/tamsiree/rxui/view/colorpicker/slider/AlphaSlider;->setColor(I)V

    .line 233
    :cond_1
    iget-boolean v1, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->isColorEditEnabled:Z

    const/16 v3, 0x8

    const/4 v4, 0x0

    const/4 v5, 0x0

    if-eqz v1, :cond_3

    .line 234
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {v1, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 235
    sget v6, Lcom/tamsiree/rxui/R$layout;->picker_edit:I

    invoke-static {v0, v6, v5}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/EditText;

    iput-object v6, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->colorEdit:Landroid/widget/EditText;

    const/4 v7, 0x1

    .line 236
    new-array v8, v7, [Landroid/text/InputFilter;

    new-instance v9, Landroid/text/InputFilter$AllCaps;

    invoke-direct {v9}, Landroid/text/InputFilter$AllCaps;-><init>()V

    aput-object v9, v8, v4

    invoke-virtual {v6, v8}, Landroid/widget/EditText;->setFilters([Landroid/text/InputFilter;)V

    .line 237
    iget-object v6, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->colorEdit:Landroid/widget/EditText;

    invoke-virtual {v6}, Landroid/widget/EditText;->setSingleLine()V

    .line 238
    iget-object v6, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->colorEdit:Landroid/widget/EditText;

    invoke-virtual {v6, v3}, Landroid/widget/EditText;->setVisibility(I)V

    .line 241
    iget-boolean v6, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->isAlphaSliderEnabled:Z

    if-eqz v6, :cond_2

    const/16 v6, 0x9

    goto :goto_0

    :cond_2
    const/4 v6, 0x7

    .line 242
    :goto_0
    iget-object v8, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->colorEdit:Landroid/widget/EditText;

    new-array v7, v7, [Landroid/text/InputFilter;

    new-instance v9, Landroid/text/InputFilter$LengthFilter;

    invoke-direct {v9, v6}, Landroid/text/InputFilter$LengthFilter;-><init>(I)V

    aput-object v9, v7, v4

    invoke-virtual {v8, v7}, Landroid/widget/EditText;->setFilters([Landroid/text/InputFilter;)V

    .line 244
    iget-object v6, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->pickerContainer:Landroid/widget/LinearLayout;

    iget-object v7, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->colorEdit:Landroid/widget/EditText;

    invoke-virtual {v6, v7, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 246
    iget-object v1, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->colorEdit:Landroid/widget/EditText;

    iget-object v6, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->initialColor:[Ljava/lang/Integer;

    invoke-direct {p0, v6}, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->getStartColor([Ljava/lang/Integer;)I

    move-result v6

    iget-boolean v7, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->isAlphaSliderEnabled:Z

    invoke-static {v6, v7}, Lcom/tamsiree/rxkit/RxImageTool;->getHexString(IZ)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 247
    iget-object v1, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->colorPickerView:Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;

    iget-object v6, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->colorEdit:Landroid/widget/EditText;

    invoke-virtual {v1, v6}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->setColorEdit(Landroid/widget/EditText;)V

    .line 249
    :cond_3
    iget-boolean v1, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->isPreviewEnabled:Z

    if-eqz v1, :cond_7

    .line 250
    sget v1, Lcom/tamsiree/rxui/R$layout;->color_preview:I

    invoke-static {v0, v1, v5}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->colorPreview:Landroid/widget/LinearLayout;

    .line 251
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 252
    iget-object v1, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->pickerContainer:Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->colorPreview:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 254
    iget-object v1, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->initialColor:[Ljava/lang/Integer;

    array-length v1, v1

    if-nez v1, :cond_4

    .line 255
    sget v1, Lcom/tamsiree/rxui/R$layout;->color_selector:I

    invoke-static {v0, v1, v5}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 256
    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v1, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_2

    :cond_4
    move v1, v4

    .line 258
    :goto_1
    iget-object v2, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->initialColor:[Ljava/lang/Integer;

    array-length v3, v2

    if-ge v1, v3, :cond_6

    iget v3, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->pickerCount:I

    if-ge v1, v3, :cond_6

    .line 259
    aget-object v2, v2, v1

    if-nez v2, :cond_5

    goto :goto_2

    .line 262
    :cond_5
    sget v2, Lcom/tamsiree/rxui/R$layout;->color_selector:I

    invoke-static {v0, v2, v5}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout;

    .line 263
    sget v3, Lcom/tamsiree/rxui/R$id;->image_preview:I

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/ImageView;

    .line 264
    new-instance v6, Landroid/graphics/drawable/ColorDrawable;

    iget-object v7, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->initialColor:[Ljava/lang/Integer;

    aget-object v7, v7, v1

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    invoke-direct {v6, v7}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v3, v6}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 265
    iget-object v3, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->colorPreview:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 268
    :cond_6
    :goto_2
    iget-object v0, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->colorPreview:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 269
    iget-object v0, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->colorPickerView:Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;

    iget-object v1, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->colorPreview:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->initialColor:[Ljava/lang/Integer;

    invoke-direct {p0, v2}, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->getStartOffset([Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->setColorPreview(Landroid/widget/LinearLayout;Ljava/lang/Integer;)V

    .line 272
    :cond_7
    iget-object v0, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog$Builder;->create()Landroidx/appcompat/app/AlertDialog;

    move-result-object v0

    return-object v0
.end method

.method public density(I)Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;
    .locals 1

    .line 112
    iget-object v0, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->colorPickerView:Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;

    invoke-virtual {v0, p1}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->setDensity(I)V

    return-object p0
.end method

.method public initialColor(I)Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;
    .locals 2

    .line 94
    iget-object v0, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->initialColor:[Ljava/lang/Integer;

    const/4 v1, 0x0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v0, v1

    return-object p0
.end method

.method public initialColors([I)Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;
    .locals 3

    const/4 v0, 0x0

    .line 99
    :goto_0
    array-length v1, p1

    if-ge v0, v1, :cond_0

    iget-object v1, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->initialColor:[Ljava/lang/Integer;

    array-length v2, v1

    if-ge v0, v2, :cond_0

    .line 100
    aget v2, p1, v0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-object p0
.end method

.method public lightnessSliderOnly()Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;
    .locals 1

    const/4 v0, 0x1

    .line 169
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->isLightnessSliderEnabled:Z

    const/4 v0, 0x0

    .line 170
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->isAlphaSliderEnabled:Z

    return-object p0
.end method

.method public noSliders()Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;
    .locals 1

    const/4 v0, 0x0

    .line 157
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->isLightnessSliderEnabled:Z

    .line 158
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->isAlphaSliderEnabled:Z

    return-object p0
.end method

.method public setColorEditTextColor(I)Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;
    .locals 1

    .line 190
    iget-object v0, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->colorPickerView:Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;

    invoke-virtual {v0, p1}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->setColorEditTextColor(I)V

    return-object p0
.end method

.method public setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;
    .locals 1

    .line 152
    iget-object v0, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-virtual {v0, p1, p2}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    return-object p0
.end method

.method public setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;
    .locals 1

    .line 147
    iget-object v0, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-virtual {v0, p1, p2}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    return-object p0
.end method

.method public setOnColorChangedListener(Lcom/tamsiree/rxui/view/colorpicker/OnColorChangedListener;)Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;
    .locals 1

    .line 117
    iget-object v0, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->colorPickerView:Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;

    invoke-virtual {v0, p1}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->addOnColorChangedListener(Lcom/tamsiree/rxui/view/colorpicker/OnColorChangedListener;)V

    return-object p0
.end method

.method public setOnColorSelectedListener(Lcom/tamsiree/rxui/view/colorpicker/OnColorSelectedListener;)Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;
    .locals 1

    .line 122
    iget-object v0, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->colorPickerView:Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;

    invoke-virtual {v0, p1}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->addOnColorSelectedListener(Lcom/tamsiree/rxui/view/colorpicker/OnColorSelectedListener;)V

    return-object p0
.end method

.method public setPickerCount(I)Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IndexOutOfBoundsException;
        }
    .end annotation

    const/4 v0, 0x1

    if-lt p1, v0, :cond_1

    const/4 v1, 0x5

    if-gt p1, v1, :cond_1

    .line 206
    iput p1, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->pickerCount:I

    if-le p1, v0, :cond_0

    .line 208
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->isPreviewEnabled:Z

    :cond_0
    return-object p0

    .line 204
    :cond_1
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    const-string v0, "Picker Can Only Support 1-5 Colors"

    invoke-direct {p1, v0}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setPositiveButton(ILcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerClickListener;)Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;
    .locals 2

    .line 137
    iget-object v0, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    new-instance v1, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder$2;

    invoke-direct {v1, p0, p2}, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder$2;-><init>(Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerClickListener;)V

    invoke-virtual {v0, p1, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    return-object p0
.end method

.method public setPositiveButton(Ljava/lang/CharSequence;Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerClickListener;)Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;
    .locals 2

    .line 127
    iget-object v0, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    new-instance v1, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder$1;

    invoke-direct {v1, p0, p2}, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder$1;-><init>(Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerClickListener;)V

    invoke-virtual {v0, p1, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    return-object p0
.end method

.method public setTitle(I)Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;
    .locals 1

    .line 89
    iget-object v0, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-virtual {v0, p1}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    return-object p0
.end method

.method public setTitle(Ljava/lang/String;)Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;
    .locals 1

    .line 84
    iget-object v0, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-virtual {v0, p1}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    return-object p0
.end method

.method public showAlphaSlider(Z)Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;
    .locals 0

    .line 175
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->isAlphaSliderEnabled:Z

    return-object p0
.end method

.method public showColorEdit(Z)Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;
    .locals 0

    .line 185
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->isColorEditEnabled:Z

    return-object p0
.end method

.method public showColorPreview(Z)Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;
    .locals 0

    .line 195
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->isPreviewEnabled:Z

    if-nez p1, :cond_0

    const/4 p1, 0x1

    .line 197
    iput p1, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->pickerCount:I

    :cond_0
    return-object p0
.end method

.method public showLightnessSlider(Z)Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;
    .locals 0

    .line 180
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->isLightnessSliderEnabled:Z

    return-object p0
.end method

.method public wheelType(Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView$WHEEL_TYPE;)Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;
    .locals 1

    .line 106
    invoke-static {p1}, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorWheelRendererBuilder;->getRenderer(Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView$WHEEL_TYPE;)Lcom/tamsiree/rxui/view/colorpicker/renderer/ColorWheelRenderer;

    move-result-object p1

    .line 107
    iget-object v0, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->colorPickerView:Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;

    invoke-virtual {v0, p1}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->setRenderer(Lcom/tamsiree/rxui/view/colorpicker/renderer/ColorWheelRenderer;)V

    return-object p0
.end method
