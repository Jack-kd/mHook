.class public Lcom/tamsiree/rxui/view/wavesidebar/adapter/AdapterContactCity;
.super Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseWaveSideAdapter;
.source "AdapterContactCity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tamsiree/rxui/view/wavesidebar/adapter/AdapterContactCity$PinnedHolder;,
        Lcom/tamsiree/rxui/view/wavesidebar/adapter/AdapterContactCity$CityHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseWaveSideAdapter<",
        "Lcom/tamsiree/rxui/model/ModelContactCity;",
        "Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseViewHolder;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 22
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseWaveSideAdapter;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/tamsiree/rxui/model/ModelContactCity;",
            ">;)V"
        }
    .end annotation

    .line 26
    invoke-direct {p0, p1, p2}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseWaveSideAdapter;-><init>(Landroid/content/Context;Ljava/util/List;)V

    return-void
.end method


# virtual methods
.method protected convert(Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseViewHolder;Lcom/tamsiree/rxui/model/ModelContactCity;)V
    .locals 2

    .line 47
    instance-of v0, p1, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AdapterContactCity$CityHolder;

    if-eqz v0, :cond_0

    .line 48
    check-cast p1, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AdapterContactCity$CityHolder;

    iget-object p1, p1, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AdapterContactCity$CityHolder;->city_name:Landroid/widget/TextView;

    iget-object p2, p2, Lcom/tamsiree/rxui/model/ModelContactCity;->name:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 50
    :cond_0
    iget-object p2, p2, Lcom/tamsiree/rxui/model/ModelContactCity;->pys:Ljava/lang/String;

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-virtual {p2, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p2

    .line 51
    check-cast p1, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AdapterContactCity$PinnedHolder;

    iget-object p1, p1, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AdapterContactCity$PinnedHolder;->city_tip:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method protected bridge synthetic convert(Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseViewHolder;Ljava/lang/Object;)V
    .locals 0

    .line 19
    check-cast p2, Lcom/tamsiree/rxui/model/ModelContactCity;

    invoke-virtual {p0, p1, p2}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AdapterContactCity;->convert(Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseViewHolder;Lcom/tamsiree/rxui/model/ModelContactCity;)V

    return-void
.end method

.method protected getDefItemViewType(I)I
    .locals 0

    .line 31
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AdapterContactCity;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/tamsiree/rxui/model/ModelContactCity;

    .line 32
    iget p1, p1, Lcom/tamsiree/rxui/model/ModelContactCity;->type:I

    return p1
.end method

.method public getLetterPosition(Ljava/lang/String;)I
    .locals 3

    const/4 v0, 0x0

    .line 56
    :goto_0
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AdapterContactCity;->getData()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 57
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AdapterContactCity;->getData()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/tamsiree/rxui/model/ModelContactCity;

    iget v1, v1, Lcom/tamsiree/rxui/model/ModelContactCity;->type:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AdapterContactCity;->getData()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/tamsiree/rxui/model/ModelContactCity;

    iget-object v1, v1, Lcom/tamsiree/rxui/model/ModelContactCity;->pys:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return v0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, -0x1

    return p1
.end method

.method protected onCreateDefViewHolder(Landroid/view/ViewGroup;I)Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseViewHolder;
    .locals 1

    if-nez p2, :cond_0

    .line 38
    new-instance p2, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AdapterContactCity$CityHolder;

    sget v0, Lcom/tamsiree/rxui/R$layout;->item_wave_contact:I

    invoke-virtual {p0, v0, p1}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AdapterContactCity;->inflateItemView(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    invoke-direct {p2, p0, p1}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AdapterContactCity$CityHolder;-><init>(Lcom/tamsiree/rxui/view/wavesidebar/adapter/AdapterContactCity;Landroid/view/View;)V

    return-object p2

    .line 40
    :cond_0
    new-instance p2, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AdapterContactCity$PinnedHolder;

    sget v0, Lcom/tamsiree/rxui/R$layout;->item_pinned_header:I

    invoke-virtual {p0, v0, p1}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AdapterContactCity;->inflateItemView(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    invoke-direct {p2, p0, p1}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AdapterContactCity$PinnedHolder;-><init>(Lcom/tamsiree/rxui/view/wavesidebar/adapter/AdapterContactCity;Landroid/view/View;)V

    return-object p2
.end method
