.class public Lcn/mhook/activity/selectapp/SetectAppAdapter;
.super Lcom/chad/library/adapter/base/BaseQuickAdapter;
.source "SetectAppAdapter.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/chad/library/adapter/base/BaseQuickAdapter<",
        "Lcn/mhook/activity/selectapp/SelectAppItem;",
        "Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;",
        ">;"
    }
.end annotation


# static fields
.field private static final TYPE_HEADER:I = 0x64


# direct methods
.method public constructor <init>(ILjava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Lcn/mhook/activity/selectapp/SelectAppItem;",
            ">;)V"
        }
    .end annotation

    .line 24
    invoke-direct {p0, p1, p2}, Lcom/chad/library/adapter/base/BaseQuickAdapter;-><init>(ILjava/util/List;)V

    return-void
.end method

.method public constructor <init>(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcn/mhook/activity/selectapp/SelectAppItem;",
            ">;)V"
        }
    .end annotation

    .line 20
    sget v0, Lcn/mhook/mhook/R$layout;->activity_select_item:I

    invoke-direct {p0, v0, p1}, Lcom/chad/library/adapter/base/BaseQuickAdapter;-><init>(ILjava/util/List;)V

    return-void
.end method


# virtual methods
.method protected convert(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;Lcn/mhook/activity/selectapp/SelectAppItem;)V
    .locals 3

    .line 42
    invoke-virtual {p2}, Lcn/mhook/activity/selectapp/SelectAppItem;->isHeader()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 43
    sget v0, Lcn/mhook/mhook/R$id;->section_title_tv:I

    invoke-virtual {p2}, Lcn/mhook/activity/selectapp/SelectAppItem;->getHeaderText()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, v0, p2}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->setText(ILjava/lang/CharSequence;)Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;

    return-void

    .line 46
    :cond_0
    sget v0, Lcn/mhook/mhook/R$id;->item_name_tv:I

    invoke-virtual {p2}, Lcn/mhook/activity/selectapp/SelectAppItem;->getAppName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->setText(ILjava/lang/CharSequence;)Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;

    move-result-object v0

    sget v1, Lcn/mhook/mhook/R$id;->item_ver:I

    .line 47
    invoke-virtual {p2}, Lcn/mhook/activity/selectapp/SelectAppItem;->getVer()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->setText(ILjava/lang/CharSequence;)Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;

    move-result-object v0

    sget v1, Lcn/mhook/mhook/R$id;->item_pkg:I

    .line 48
    invoke-virtual {p2}, Lcn/mhook/activity/selectapp/SelectAppItem;->getPkg()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->setText(ILjava/lang/CharSequence;)Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;

    .line 49
    sget-object v0, Lcn/mhook/activity/selectapp/SelectActivity;->ret:Lcom/alibaba/fastjson/JSONArray;

    invoke-virtual {p2}, Lcn/mhook/activity/selectapp/SelectAppItem;->getPkg()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Lcom/alibaba/fastjson/JSONArray;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    .line 50
    sget p2, Lcn/mhook/mhook/R$id;->appInfoItem:I

    invoke-virtual {p1, p2}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object p1

    sget p2, Lcn/mhook/mhook/R$drawable;->md_card_selected_bg:I

    invoke-virtual {p1, p2}, Landroid/view/View;->setBackgroundResource(I)V

    return-void

    .line 52
    :cond_1
    sget p2, Lcn/mhook/mhook/R$id;->appInfoItem:I

    invoke-virtual {p1, p2}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object p1

    sget p2, Lcn/mhook/mhook/R$drawable;->md_card_bg:I

    invoke-virtual {p1, p2}, Landroid/view/View;->setBackgroundResource(I)V

    return-void
.end method

.method protected bridge synthetic convert(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;Ljava/lang/Object;)V
    .locals 0

    .line 15
    check-cast p2, Lcn/mhook/activity/selectapp/SelectAppItem;

    invoke-virtual {p0, p1, p2}, Lcn/mhook/activity/selectapp/SetectAppAdapter;->convert(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;Lcn/mhook/activity/selectapp/SelectAppItem;)V

    return-void
.end method

.method protected getDefItemViewType(I)I
    .locals 1

    .line 29
    invoke-virtual {p0}, Lcn/mhook/activity/selectapp/SetectAppAdapter;->getData()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcn/mhook/activity/selectapp/SelectAppItem;

    invoke-virtual {p1}, Lcn/mhook/activity/selectapp/SelectAppItem;->isHeader()Z

    move-result p1

    if-eqz p1, :cond_0

    const/16 p1, 0x64

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method protected onCreateDefViewHolder(Landroid/view/ViewGroup;I)Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;
    .locals 1

    const/16 v0, 0x64

    if-ne p2, v0, :cond_0

    .line 35
    sget p2, Lcn/mhook/mhook/R$layout;->select_app_section:I

    invoke-virtual {p0, p1, p2}, Lcn/mhook/activity/selectapp/SetectAppAdapter;->createBaseViewHolder(Landroid/view/ViewGroup;I)Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;

    move-result-object p1

    return-object p1

    .line 37
    :cond_0
    invoke-super {p0, p1, p2}, Lcom/chad/library/adapter/base/BaseQuickAdapter;->onCreateDefViewHolder(Landroid/view/ViewGroup;I)Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;

    move-result-object p1

    return-object p1
.end method
