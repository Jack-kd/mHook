.class public Lcom/tamsiree/rxui/view/colorpicker/ColorPickerPreference;
.super Landroid/preference/Preference;
.source "ColorPickerPreference.java"


# instance fields
.field protected alphaSlider:Z

.field protected colorIndicator:Landroid/widget/ImageView;

.field protected density:I

.field protected lightSlider:Z

.field private pickerButtonCancel:Ljava/lang/String;

.field private pickerButtonOk:Ljava/lang/String;

.field private pickerTitle:Ljava/lang/String;

.field protected selectedColor:I

.field protected wheelType:Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView$WHEEL_TYPE;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 42
    invoke-direct {p0, p1}, Landroid/preference/Preference;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    .line 31
    iput p1, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerPreference;->selectedColor:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 46
    invoke-direct {p0, p1, p2}, Landroid/preference/Preference;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 v0, 0x0

    .line 31
    iput v0, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerPreference;->selectedColor:I

    .line 47
    invoke-direct {p0, p1, p2}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerPreference;->initWith(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 51
    invoke-direct {p0, p1, p2, p3}, Landroid/preference/Preference;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p3, 0x0

    .line 31
    iput p3, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerPreference;->selectedColor:I

    .line 52
    invoke-direct {p0, p1, p2}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerPreference;->initWith(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public static darken(IF)I
    .locals 4

    .line 56
    invoke-static {p0}, Landroid/graphics/Color;->alpha(I)I

    move-result v0

    .line 57
    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v1

    .line 58
    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v2

    .line 59
    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result p0

    int-to-float v1, v1

    mul-float/2addr v1, p1

    float-to-int v1, v1

    const/4 v3, 0x0

    .line 62
    invoke-static {v1, v3}, Ljava/lang/Math;->max(II)I

    move-result v1

    int-to-float v2, v2

    mul-float/2addr v2, p1

    float-to-int v2, v2

    .line 63
    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    int-to-float p0, p0

    mul-float/2addr p0, p1

    float-to-int p0, p0

    .line 64
    invoke-static {p0, v3}, Ljava/lang/Math;->max(II)I

    move-result p0

    .line 61
    invoke-static {v0, v1, v2, p0}, Landroid/graphics/Color;->argb(IIII)I

    move-result p0

    return p0
.end method

.method private initWith(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2

    .line 68
    sget-object v0, Lcom/tamsiree/rxui/R$styleable;->ColorPickerPreference:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 71
    :try_start_0
    sget p2, Lcom/tamsiree/rxui/R$styleable;->ColorPickerPreference_alphaSlider:I

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    iput-boolean p2, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerPreference;->alphaSlider:Z

    .line 72
    sget p2, Lcom/tamsiree/rxui/R$styleable;->ColorPickerPreference_lightnessSlider:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    iput-boolean p2, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerPreference;->lightSlider:Z

    .line 74
    sget p2, Lcom/tamsiree/rxui/R$styleable;->ColorPickerPreference_density:I

    const/16 v1, 0xa

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerPreference;->density:I

    .line 75
    sget p2, Lcom/tamsiree/rxui/R$styleable;->ColorPickerPreference_wheelType:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    invoke-static {p2}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView$WHEEL_TYPE;->indexOf(I)Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView$WHEEL_TYPE;

    move-result-object p2

    iput-object p2, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerPreference;->wheelType:Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView$WHEEL_TYPE;

    .line 77
    sget p2, Lcom/tamsiree/rxui/R$styleable;->ColorPickerPreference_initialColor:I

    const/4 v0, -0x1

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerPreference;->selectedColor:I

    .line 79
    sget p2, Lcom/tamsiree/rxui/R$styleable;->ColorPickerPreference_pickerTitle:I

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerPreference;->pickerTitle:Ljava/lang/String;

    if-nez p2, :cond_0

    .line 81
    const-string p2, "Choose color"

    iput-object p2, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerPreference;->pickerTitle:Ljava/lang/String;

    .line 84
    :cond_0
    sget p2, Lcom/tamsiree/rxui/R$styleable;->ColorPickerPreference_pickerButtonCancel:I

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerPreference;->pickerButtonCancel:Ljava/lang/String;

    if-nez p2, :cond_1

    .line 86
    const-string p2, "cancel"

    iput-object p2, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerPreference;->pickerButtonCancel:Ljava/lang/String;

    .line 89
    :cond_1
    sget p2, Lcom/tamsiree/rxui/R$styleable;->ColorPickerPreference_pickerButtonOk:I

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerPreference;->pickerButtonOk:Ljava/lang/String;

    if-nez p2, :cond_2

    .line 91
    const-string p2, "ok"

    iput-object p2, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerPreference;->pickerButtonOk:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 95
    :cond_2
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 98
    sget p1, Lcom/tamsiree/rxui/R$layout;->color_widget:I

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerPreference;->setWidgetLayoutResource(I)V

    return-void

    :catchall_0
    move-exception p2

    .line 95
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 96
    throw p2
.end method


# virtual methods
.method protected onBindView(Landroid/view/View;)V
    .locals 4

    .line 103
    invoke-super {p0, p1}, Landroid/preference/Preference;->onBindView(Landroid/view/View;)V

    .line 105
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 108
    sget v1, Lcom/tamsiree/rxui/R$id;->color_indicator:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerPreference;->colorIndicator:Landroid/widget/ImageView;

    .line 110
    invoke-virtual {p1}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 111
    instance-of v1, p1, Landroid/graphics/drawable/GradientDrawable;

    if-eqz v1, :cond_0

    .line 112
    check-cast p1, Landroid/graphics/drawable/GradientDrawable;

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    const/4 v1, 0x1

    if-nez p1, :cond_1

    .line 116
    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 117
    invoke-virtual {p1, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 120
    :cond_1
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerPreference;->isEnabled()Z

    move-result v2

    if-eqz v2, :cond_2

    iget v2, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerPreference;->selectedColor:I

    goto :goto_1

    :cond_2
    iget v2, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerPreference;->selectedColor:I

    const/high16 v3, 0x3f000000    # 0.5f

    .line 122
    invoke-static {v2, v3}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerPreference;->darken(IF)I

    move-result v2

    .line 124
    :goto_1
    invoke-virtual {p1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v3, 0x3f800000    # 1.0f

    .line 128
    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    .line 125
    invoke-static {v1, v3, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v0

    float-to-int v0, v0

    const v1, 0x3f4ccccd    # 0.8f

    .line 129
    invoke-static {v2, v1}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerPreference;->darken(IF)I

    move-result v1

    .line 125
    invoke-virtual {p1, v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 131
    iget-object v0, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerPreference;->colorIndicator:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method protected onClick()V
    .locals 3

    .line 150
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerPreference;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->with(Landroid/content/Context;)Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerPreference;->pickerTitle:Ljava/lang/String;

    .line 151
    invoke-virtual {v0, v1}, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->setTitle(Ljava/lang/String;)Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;

    move-result-object v0

    iget v1, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerPreference;->selectedColor:I

    .line 152
    invoke-virtual {v0, v1}, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->initialColor(I)Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerPreference;->wheelType:Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView$WHEEL_TYPE;

    .line 153
    invoke-virtual {v0, v1}, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->wheelType(Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView$WHEEL_TYPE;)Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;

    move-result-object v0

    iget v1, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerPreference;->density:I

    .line 154
    invoke-virtual {v0, v1}, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->density(I)Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerPreference;->pickerButtonOk:Ljava/lang/String;

    new-instance v2, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerPreference$1;

    invoke-direct {v2, p0}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerPreference$1;-><init>(Lcom/tamsiree/rxui/view/colorpicker/ColorPickerPreference;)V

    .line 155
    invoke-virtual {v0, v1, v2}, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->setPositiveButton(Ljava/lang/CharSequence;Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerClickListener;)Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerPreference;->pickerButtonCancel:Ljava/lang/String;

    const/4 v2, 0x0

    .line 161
    invoke-virtual {v0, v1, v2}, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;

    move-result-object v0

    .line 163
    iget-boolean v1, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerPreference;->alphaSlider:Z

    if-nez v1, :cond_0

    iget-boolean v2, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerPreference;->lightSlider:Z

    if-nez v2, :cond_0

    .line 164
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->noSliders()Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;

    goto :goto_0

    :cond_0
    if-nez v1, :cond_1

    .line 166
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->lightnessSliderOnly()Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;

    goto :goto_0

    .line 167
    :cond_1
    iget-boolean v1, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerPreference;->lightSlider:Z

    if-nez v1, :cond_2

    .line 168
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->alphaSliderOnly()Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;

    .line 173
    :cond_2
    :goto_0
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->build()Landroidx/appcompat/app/AlertDialog;

    move-result-object v0

    .line 174
    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog;->show()V

    return-void
.end method

.method protected onSetInitialValue(ZLjava/lang/Object;)V
    .locals 0

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    .line 144
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerPreference;->getPersistedInt(I)I

    move-result p1

    goto :goto_0

    :cond_0
    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p1

    :goto_0
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerPreference;->setValue(I)V

    return-void
.end method

.method public setValue(I)V
    .locals 1

    .line 135
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerPreference;->callChangeListener(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 136
    iput p1, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerPreference;->selectedColor:I

    .line 137
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerPreference;->persistInt(I)Z

    .line 138
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerPreference;->notifyChanged()V

    :cond_0
    return-void
.end method
