.class public Lcn/mhook/activity/appxw/AppWXAdapter;
.super Lcom/chad/library/adapter/base/BaseQuickAdapter;
.source "AppWXAdapter.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/chad/library/adapter/base/BaseQuickAdapter<",
        "Lcn/mhook/activity/appxw/AppWXItem;",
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
            "Lcn/mhook/activity/appxw/AppWXItem;",
            ">;)V"
        }
    .end annotation

    .line 21
    invoke-direct {p0, p1, p2}, Lcom/chad/library/adapter/base/BaseQuickAdapter;-><init>(ILjava/util/List;)V

    return-void
.end method

.method static synthetic access$000(Lcn/mhook/activity/appxw/AppWXAdapter;)Landroid/content/Context;
    .locals 0

    .line 17
    invoke-virtual {p0}, Lcn/mhook/activity/appxw/AppWXAdapter;->getContext()Landroid/content/Context;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method protected convert(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;Lcn/mhook/activity/appxw/AppWXItem;)V
    .locals 3

    .line 26
    sget v0, Lcn/mhook/mhook/R$id;->item_name_tv:I

    invoke-virtual {p2}, Lcn/mhook/activity/appxw/AppWXItem;->getAppName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->setText(ILjava/lang/CharSequence;)Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;

    move-result-object v0

    sget v1, Lcn/mhook/mhook/R$id;->item_ver:I

    .line 27
    invoke-virtual {p2}, Lcn/mhook/activity/appxw/AppWXItem;->getVer()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->setText(ILjava/lang/CharSequence;)Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;

    move-result-object v0

    sget v1, Lcn/mhook/mhook/R$id;->item_pkg:I

    .line 28
    invoke-virtual {p2}, Lcn/mhook/activity/appxw/AppWXItem;->getPkg()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->setText(ILjava/lang/CharSequence;)Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;

    .line 29
    sget v0, Lcn/mhook/mhook/R$id;->appInfoItem:I

    invoke-virtual {p1, v0}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/appxw/AppWXAdapter$1;

    invoke-direct {v0, p0, p2}, Lcn/mhook/activity/appxw/AppWXAdapter$1;-><init>(Lcn/mhook/activity/appxw/AppWXAdapter;Lcn/mhook/activity/appxw/AppWXItem;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method protected bridge synthetic convert(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;Ljava/lang/Object;)V
    .locals 0

    .line 17
    check-cast p2, Lcn/mhook/activity/appxw/AppWXItem;

    invoke-virtual {p0, p1, p2}, Lcn/mhook/activity/appxw/AppWXAdapter;->convert(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;Lcn/mhook/activity/appxw/AppWXItem;)V

    return-void
.end method
