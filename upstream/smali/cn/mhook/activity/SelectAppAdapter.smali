.class public Lcn/mhook/activity/SelectAppAdapter;
.super Lcom/chad/library/adapter/base/BaseQuickAdapter;
.source "SelectAppAdapter.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/chad/library/adapter/base/BaseQuickAdapter<",
        "Lcn/mhook/activity/SelectAppItem;",
        "Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(ILjava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Lcn/mhook/activity/SelectAppItem;",
            ">;)V"
        }
    .end annotation

    .line 17
    invoke-direct {p0, p1, p2}, Lcom/chad/library/adapter/base/BaseQuickAdapter;-><init>(ILjava/util/List;)V

    return-void
.end method


# virtual methods
.method protected convert(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;Lcn/mhook/activity/SelectAppItem;)V
    .locals 2

    .line 22
    sget v0, Lcn/mhook/mhook/R$id;->name:I

    invoke-virtual {p2}, Lcn/mhook/activity/SelectAppItem;->getAppName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->setText(ILjava/lang/CharSequence;)Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;

    move-result-object p1

    sget v0, Lcn/mhook/mhook/R$id;->ver:I

    .line 23
    invoke-virtual {p2}, Lcn/mhook/activity/SelectAppItem;->getAppVer()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->setText(ILjava/lang/CharSequence;)Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;

    move-result-object p1

    sget v0, Lcn/mhook/mhook/R$id;->pkg:I

    .line 24
    invoke-virtual {p2}, Lcn/mhook/activity/SelectAppItem;->getAppPkg()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->setText(ILjava/lang/CharSequence;)Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;

    move-result-object p1

    sget v0, Lcn/mhook/mhook/R$id;->icon:I

    .line 25
    invoke-virtual {p2}, Lcn/mhook/activity/SelectAppItem;->getLogo()Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-virtual {p1, v0, p2}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->setImageDrawable(ILandroid/graphics/drawable/Drawable;)Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;

    return-void
.end method

.method protected bridge synthetic convert(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;Ljava/lang/Object;)V
    .locals 0

    .line 13
    check-cast p2, Lcn/mhook/activity/SelectAppItem;

    invoke-virtual {p0, p1, p2}, Lcn/mhook/activity/SelectAppAdapter;->convert(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;Lcn/mhook/activity/SelectAppItem;)V

    return-void
.end method
