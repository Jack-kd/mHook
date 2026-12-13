.class Lcom/tamsiree/rxui/view/wavesidebar/adapter/AdapterContactCity$CityHolder;
.super Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseViewHolder;
.source "AdapterContactCity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tamsiree/rxui/view/wavesidebar/adapter/AdapterContactCity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "CityHolder"
.end annotation


# instance fields
.field city_name:Landroid/widget/TextView;

.field final synthetic this$0:Lcom/tamsiree/rxui/view/wavesidebar/adapter/AdapterContactCity;


# direct methods
.method public constructor <init>(Lcom/tamsiree/rxui/view/wavesidebar/adapter/AdapterContactCity;Landroid/view/View;)V
    .locals 0

    .line 68
    iput-object p1, p0, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AdapterContactCity$CityHolder;->this$0:Lcom/tamsiree/rxui/view/wavesidebar/adapter/AdapterContactCity;

    .line 69
    invoke-direct {p0, p2}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseViewHolder;-><init>(Landroid/view/View;)V

    .line 70
    sget p1, Lcom/tamsiree/rxui/R$id;->tv_contact_name:I

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AdapterContactCity$CityHolder;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AdapterContactCity$CityHolder;->city_name:Landroid/widget/TextView;

    return-void
.end method
