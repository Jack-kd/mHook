.class public Lcom/tamsiree/rxui/view/dialog/wheel/DateArrayAdapter;
.super Lcom/tamsiree/rxui/view/dialog/wheel/ArrayWheelAdapter;
.source "DateArrayAdapter.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/tamsiree/rxui/view/dialog/wheel/ArrayWheelAdapter<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field currentItem:I

.field currentValue:I


# direct methods
.method public constructor <init>(Landroid/content/Context;[Ljava/lang/String;I)V
    .locals 0

    .line 22
    invoke-direct {p0, p1, p2}, Lcom/tamsiree/rxui/view/dialog/wheel/ArrayWheelAdapter;-><init>(Landroid/content/Context;[Ljava/lang/Object;)V

    .line 23
    iput p3, p0, Lcom/tamsiree/rxui/view/dialog/wheel/DateArrayAdapter;->currentValue:I

    const/16 p1, 0x10

    .line 24
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/dialog/wheel/DateArrayAdapter;->setTextSize(I)V

    return-void
.end method


# virtual methods
.method protected configureTextView(Landroid/widget/TextView;)V
    .locals 1

    .line 29
    invoke-super {p0, p1}, Lcom/tamsiree/rxui/view/dialog/wheel/ArrayWheelAdapter;->configureTextView(Landroid/widget/TextView;)V

    .line 33
    sget-object v0, Landroid/graphics/Typeface;->SANS_SERIF:Landroid/graphics/Typeface;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    return-void
.end method

.method public getItem(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 0

    .line 38
    iput p1, p0, Lcom/tamsiree/rxui/view/dialog/wheel/DateArrayAdapter;->currentItem:I

    .line 39
    invoke-super {p0, p1, p2, p3}, Lcom/tamsiree/rxui/view/dialog/wheel/ArrayWheelAdapter;->getItem(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method
