.class public Lcom/tamsiree/rxui/view/dialog/wheel/AdapterWheel;
.super Lcom/tamsiree/rxui/view/dialog/wheel/AbstractWheelTextAdapter;
.source "AdapterWheel.java"


# instance fields
.field private adapter:Lcom/tamsiree/rxui/view/dialog/wheel/WheelAdapter;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/tamsiree/rxui/view/dialog/wheel/WheelAdapter;)V
    .locals 0

    .line 22
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/dialog/wheel/AbstractWheelTextAdapter;-><init>(Landroid/content/Context;)V

    .line 24
    iput-object p2, p0, Lcom/tamsiree/rxui/view/dialog/wheel/AdapterWheel;->adapter:Lcom/tamsiree/rxui/view/dialog/wheel/WheelAdapter;

    return-void
.end method


# virtual methods
.method public getAdapter()Lcom/tamsiree/rxui/view/dialog/wheel/WheelAdapter;
    .locals 1

    .line 32
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/AdapterWheel;->adapter:Lcom/tamsiree/rxui/view/dialog/wheel/WheelAdapter;

    return-object v0
.end method

.method protected getItemText(I)Ljava/lang/CharSequence;
    .locals 1

    .line 42
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/AdapterWheel;->adapter:Lcom/tamsiree/rxui/view/dialog/wheel/WheelAdapter;

    invoke-interface {v0, p1}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelAdapter;->getItem(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getItemsCount()I
    .locals 1

    .line 37
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/AdapterWheel;->adapter:Lcom/tamsiree/rxui/view/dialog/wheel/WheelAdapter;

    invoke-interface {v0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelAdapter;->getItemsCount()I

    move-result v0

    return v0
.end method
