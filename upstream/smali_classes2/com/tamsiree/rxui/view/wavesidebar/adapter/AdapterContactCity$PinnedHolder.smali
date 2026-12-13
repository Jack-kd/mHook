.class Lcom/tamsiree/rxui/view/wavesidebar/adapter/AdapterContactCity$PinnedHolder;
.super Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseViewHolder;
.source "AdapterContactCity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tamsiree/rxui/view/wavesidebar/adapter/AdapterContactCity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "PinnedHolder"
.end annotation


# instance fields
.field city_tip:Landroid/widget/TextView;

.field final synthetic this$0:Lcom/tamsiree/rxui/view/wavesidebar/adapter/AdapterContactCity;


# direct methods
.method public constructor <init>(Lcom/tamsiree/rxui/view/wavesidebar/adapter/AdapterContactCity;Landroid/view/View;)V
    .locals 0

    .line 79
    iput-object p1, p0, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AdapterContactCity$PinnedHolder;->this$0:Lcom/tamsiree/rxui/view/wavesidebar/adapter/AdapterContactCity;

    .line 80
    invoke-direct {p0, p2}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseViewHolder;-><init>(Landroid/view/View;)V

    .line 81
    sget p1, Lcom/tamsiree/rxui/R$id;->city_tip:I

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AdapterContactCity$PinnedHolder;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AdapterContactCity$PinnedHolder;->city_tip:Landroid/widget/TextView;

    return-void
.end method
