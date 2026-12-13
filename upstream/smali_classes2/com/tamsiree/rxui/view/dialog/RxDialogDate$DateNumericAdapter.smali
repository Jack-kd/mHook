.class Lcom/tamsiree/rxui/view/dialog/RxDialogDate$DateNumericAdapter;
.super Lcom/tamsiree/rxui/view/dialog/wheel/NumericWheelAdapter;
.source "RxDialogDate.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tamsiree/rxui/view/dialog/RxDialogDate;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DateNumericAdapter"
.end annotation


# instance fields
.field currentItem:I

.field currentValue:I

.field final synthetic this$0:Lcom/tamsiree/rxui/view/dialog/RxDialogDate;


# direct methods
.method public constructor <init>(Lcom/tamsiree/rxui/view/dialog/RxDialogDate;Landroid/content/Context;III)V
    .locals 0

    .line 314
    iput-object p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate$DateNumericAdapter;->this$0:Lcom/tamsiree/rxui/view/dialog/RxDialogDate;

    .line 315
    invoke-direct {p0, p2, p3, p4}, Lcom/tamsiree/rxui/view/dialog/wheel/NumericWheelAdapter;-><init>(Landroid/content/Context;II)V

    .line 316
    iput p5, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate$DateNumericAdapter;->currentValue:I

    const/16 p1, 0x10

    .line 317
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/dialog/RxDialogDate$DateNumericAdapter;->setTextSize(I)V

    return-void
.end method


# virtual methods
.method protected configureTextView(Landroid/widget/TextView;)V
    .locals 1

    .line 322
    invoke-super {p0, p1}, Lcom/tamsiree/rxui/view/dialog/wheel/NumericWheelAdapter;->configureTextView(Landroid/widget/TextView;)V

    .line 326
    sget-object v0, Landroid/graphics/Typeface;->SANS_SERIF:Landroid/graphics/Typeface;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    return-void
.end method

.method public getItem(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 0

    .line 331
    iput p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate$DateNumericAdapter;->currentItem:I

    .line 332
    invoke-super {p0, p1, p2, p3}, Lcom/tamsiree/rxui/view/dialog/wheel/NumericWheelAdapter;->getItem(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method
