.class public final Lcom/tamsiree/rxui/adapter/AdapterCardViewModelPicture;
.super Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterStack;
.source "AdapterCardViewModelPicture.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tamsiree/rxui/adapter/AdapterCardViewModelPicture$ColorItemViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterStack<",
        "Lcom/tamsiree/rxui/model/ModelPicture;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u00004\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001:\u0001\u0012B\u000f\u0012\u0008\u0010\u0003\u001a\u0004\u0018\u00010\u0004\u00a2\u0006\u0002\u0010\u0005J \u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\u00022\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u000cH\u0016J\u0010\u0010\r\u001a\u00020\n2\u0006\u0010\t\u001a\u00020\nH\u0016J\u0018\u0010\u000e\u001a\u00020\u000c2\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\nH\u0014\u00a8\u0006\u0013"
    }
    d2 = {
        "Lcom/tamsiree/rxui/adapter/AdapterCardViewModelPicture;",
        "Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterStack;",
        "Lcom/tamsiree/rxui/model/ModelPicture;",
        "context",
        "Landroid/content/Context;",
        "(Landroid/content/Context;)V",
        "bindView",
        "",
        "data",
        "position",
        "",
        "holder",
        "Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;",
        "getItemViewType",
        "onCreateView",
        "parent",
        "Landroid/view/ViewGroup;",
        "viewType",
        "ColorItemViewHolder",
        "RxUI_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x1,
        0x10
    }
.end annotation


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 16
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterStack;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public bindView(Lcom/tamsiree/rxui/model/ModelPicture;ILcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;)V
    .locals 1

    const-string v0, "data"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "holder"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 18
    instance-of v0, p3, Lcom/tamsiree/rxui/adapter/AdapterCardViewModelPicture$ColorItemViewHolder;

    if-eqz v0, :cond_1

    .line 20
    check-cast p3, Lcom/tamsiree/rxui/adapter/AdapterCardViewModelPicture$ColorItemViewHolder;

    invoke-virtual {p3, p1, p2}, Lcom/tamsiree/rxui/adapter/AdapterCardViewModelPicture$ColorItemViewHolder;->onBind(Lcom/tamsiree/rxui/model/ModelPicture;I)V

    .line 21
    invoke-virtual {p0}, Lcom/tamsiree/rxui/adapter/AdapterCardViewModelPicture;->getItemCount()I

    move-result p1

    const/4 p2, 0x2

    if-ge p1, p2, :cond_0

    .line 22
    invoke-virtual {p3}, Lcom/tamsiree/rxui/adapter/AdapterCardViewModelPicture$ColorItemViewHolder;->getMRxTextAutoZoom()Lcom/tamsiree/rxui/view/RxTextAutoZoom;

    move-result-object p1

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->setVisibility(I)V

    return-void

    .line 24
    :cond_0
    invoke-virtual {p3}, Lcom/tamsiree/rxui/adapter/AdapterCardViewModelPicture$ColorItemViewHolder;->getMRxTextAutoZoom()Lcom/tamsiree/rxui/view/RxTextAutoZoom;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->setVisibility(I)V

    :cond_1
    return-void
.end method

.method public bridge synthetic bindView(Ljava/lang/Object;ILcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;)V
    .locals 0

    .line 16
    check-cast p1, Lcom/tamsiree/rxui/model/ModelPicture;

    invoke-virtual {p0, p1, p2, p3}, Lcom/tamsiree/rxui/adapter/AdapterCardViewModelPicture;->bindView(Lcom/tamsiree/rxui/model/ModelPicture;ILcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;)V

    return-void
.end method

.method public getItemViewType(I)I
    .locals 0

    .line 35
    sget p1, Lcom/tamsiree/rxui/R$layout;->card_item_picture:I

    return p1
.end method

.method protected onCreateView(Landroid/view/ViewGroup;I)Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;
    .locals 2

    const-string p2, "parent"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 30
    invoke-virtual {p0}, Lcom/tamsiree/rxui/adapter/AdapterCardViewModelPicture;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object p2

    sget v0, Lcom/tamsiree/rxui/R$layout;->card_item_picture:I

    const/4 v1, 0x0

    invoke-virtual {p2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 31
    new-instance p2, Lcom/tamsiree/rxui/adapter/AdapterCardViewModelPicture$ColorItemViewHolder;

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p2, p1}, Lcom/tamsiree/rxui/adapter/AdapterCardViewModelPicture$ColorItemViewHolder;-><init>(Landroid/view/View;)V

    check-cast p2, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;

    return-object p2
.end method
