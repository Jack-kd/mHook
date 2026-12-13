.class public Lcom/tamsiree/rxui/view/dialog/wheel/DateNumericAdapter;
.super Lcom/tamsiree/rxui/view/dialog/wheel/NumericWheelAdapter;
.source "DateNumericAdapter.java"


# instance fields
.field currentItem:I

.field currentValue:I


# direct methods
.method public constructor <init>(Landroid/content/Context;III)V
    .locals 0

    .line 23
    invoke-direct {p0, p1, p2, p3}, Lcom/tamsiree/rxui/view/dialog/wheel/NumericWheelAdapter;-><init>(Landroid/content/Context;II)V

    .line 24
    iput p4, p0, Lcom/tamsiree/rxui/view/dialog/wheel/DateNumericAdapter;->currentValue:I

    const/16 p1, 0x10

    .line 25
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/dialog/wheel/DateNumericAdapter;->setTextSize(I)V

    return-void
.end method


# virtual methods
.method protected configureTextView(Landroid/widget/TextView;)V
    .locals 1

    .line 30
    invoke-super {p0, p1}, Lcom/tamsiree/rxui/view/dialog/wheel/NumericWheelAdapter;->configureTextView(Landroid/widget/TextView;)V

    .line 34
    sget-object v0, Landroid/graphics/Typeface;->SANS_SERIF:Landroid/graphics/Typeface;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    return-void
.end method

.method public getItem(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 0

    .line 39
    iput p1, p0, Lcom/tamsiree/rxui/view/dialog/wheel/DateNumericAdapter;->currentItem:I

    .line 40
    invoke-super {p0, p1, p2, p3}, Lcom/tamsiree/rxui/view/dialog/wheel/NumericWheelAdapter;->getItem(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method
