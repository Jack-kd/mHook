.class public Lcn/mhook/mhook/CustomPopup;
.super Lcom/lxj/xpopup/core/CenterPopupView;
.source "CustomPopup.java"


# instance fields
.field appVer:Ljava/lang/String;

.field cfgVer:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 17
    invoke-direct {p0, p1}, Lcom/lxj/xpopup/core/CenterPopupView;-><init>(Landroid/content/Context;)V

    .line 18
    iput-object p2, p0, Lcn/mhook/mhook/CustomPopup;->cfgVer:Ljava/lang/String;

    .line 19
    iput-object p3, p0, Lcn/mhook/mhook/CustomPopup;->appVer:Ljava/lang/String;

    return-void
.end method

.method private getQMUICommonListItemView(Lcom/qmuiteam/qmui/widget/grouplist/QMUIGroupListView;Ljava/lang/String;Ljava/lang/String;)Lcom/qmuiteam/qmui/widget/grouplist/QMUICommonListItemView;
    .locals 0

    .line 43
    invoke-virtual {p1, p2}, Lcom/qmuiteam/qmui/widget/grouplist/QMUIGroupListView;->createItemView(Ljava/lang/CharSequence;)Lcom/qmuiteam/qmui/widget/grouplist/QMUICommonListItemView;

    move-result-object p1

    const/4 p2, 0x0

    .line 44
    invoke-virtual {p1, p2}, Lcom/qmuiteam/qmui/widget/grouplist/QMUICommonListItemView;->setAccessoryType(I)V

    .line 45
    invoke-virtual {p1, p3}, Lcom/qmuiteam/qmui/widget/grouplist/QMUICommonListItemView;->setDetailText(Ljava/lang/CharSequence;)V

    return-object p1
.end method


# virtual methods
.method protected getImplLayoutId()I
    .locals 1

    .line 25
    sget v0, Lcn/mhook/mhook/R$layout;->hook_activity_status_popup:I

    return v0
.end method

.method protected getMaxHeight()I
    .locals 1

    .line 57
    invoke-super {p0}, Lcom/lxj/xpopup/core/CenterPopupView;->getMaxHeight()I

    move-result v0

    return v0
.end method

.method protected getMaxWidth()I
    .locals 1

    .line 52
    invoke-super {p0}, Lcom/lxj/xpopup/core/CenterPopupView;->getMaxWidth()I

    move-result v0

    return v0
.end method

.method protected getPopupAnimator()Lcom/lxj/xpopup/animator/PopupAnimator;
    .locals 1

    .line 62
    invoke-super {p0}, Lcom/lxj/xpopup/core/CenterPopupView;->getPopupAnimator()Lcom/lxj/xpopup/animator/PopupAnimator;

    move-result-object v0

    return-object v0
.end method

.method protected getPopupHeight()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method protected getPopupWidth()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method protected onCreate()V
    .locals 6

    .line 30
    invoke-super {p0}, Lcom/lxj/xpopup/core/CenterPopupView;->onCreate()V

    .line 31
    sget v0, Lcn/mhook/mhook/R$id;->groupListView:I

    invoke-virtual {p0, v0}, Lcn/mhook/mhook/CustomPopup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/qmuiteam/qmui/widget/grouplist/QMUIGroupListView;

    .line 32
    iget-object v1, p0, Lcn/mhook/mhook/CustomPopup;->cfgVer:Ljava/lang/String;

    iget-object v2, p0, Lcn/mhook/mhook/CustomPopup;->appVer:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string/jumbo v1, "\u901a\u8fc7"

    goto :goto_0

    :cond_0
    const-string/jumbo v1, "\u4e0d\u901a\u8fc7"

    :goto_0
    const-string/jumbo v2, "\u7248\u672c\u5bf9\u6bd4"

    invoke-direct {p0, v0, v2, v1}, Lcn/mhook/mhook/CustomPopup;->getQMUICommonListItemView(Lcom/qmuiteam/qmui/widget/grouplist/QMUIGroupListView;Ljava/lang/String;Ljava/lang/String;)Lcom/qmuiteam/qmui/widget/grouplist/QMUICommonListItemView;

    move-result-object v1

    .line 33
    invoke-virtual {v1}, Lcom/qmuiteam/qmui/widget/grouplist/QMUICommonListItemView;->getDetailTextView()Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {p0}, Lcn/mhook/mhook/CustomPopup;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    iget-object v4, p0, Lcn/mhook/mhook/CustomPopup;->cfgVer:Ljava/lang/String;

    iget-object v5, p0, Lcn/mhook/mhook/CustomPopup;->appVer:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    sget v4, Lcn/mhook/mhook/R$color;->green:I

    goto :goto_1

    :cond_1
    sget v4, Lcn/mhook/mhook/R$color;->red:I

    :goto_1
    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 34
    invoke-virtual {p0}, Lcn/mhook/mhook/CustomPopup;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/qmuiteam/qmui/widget/grouplist/QMUIGroupListView;->newSection(Landroid/content/Context;)Lcom/qmuiteam/qmui/widget/grouplist/QMUIGroupListView$Section;

    move-result-object v2

    const-string/jumbo v3, "\u914d\u7f6e\u68c0\u6d4b"

    .line 35
    invoke-virtual {v2, v3}, Lcom/qmuiteam/qmui/widget/grouplist/QMUIGroupListView$Section;->setTitle(Ljava/lang/CharSequence;)Lcom/qmuiteam/qmui/widget/grouplist/QMUIGroupListView$Section;

    move-result-object v2

    const/4 v3, 0x0

    .line 36
    invoke-virtual {v2, v1, v3}, Lcom/qmuiteam/qmui/widget/grouplist/QMUIGroupListView$Section;->addItemView(Lcom/qmuiteam/qmui/widget/grouplist/QMUICommonListItemView;Landroid/view/View$OnClickListener;)Lcom/qmuiteam/qmui/widget/grouplist/QMUIGroupListView$Section;

    move-result-object v1

    const-string/jumbo v2, "\u914d\u7f6e\u7248\u672c"

    iget-object v4, p0, Lcn/mhook/mhook/CustomPopup;->cfgVer:Ljava/lang/String;

    .line 37
    invoke-direct {p0, v0, v2, v4}, Lcn/mhook/mhook/CustomPopup;->getQMUICommonListItemView(Lcom/qmuiteam/qmui/widget/grouplist/QMUIGroupListView;Ljava/lang/String;Ljava/lang/String;)Lcom/qmuiteam/qmui/widget/grouplist/QMUICommonListItemView;

    move-result-object v2

    invoke-virtual {v1, v2, v3}, Lcom/qmuiteam/qmui/widget/grouplist/QMUIGroupListView$Section;->addItemView(Lcom/qmuiteam/qmui/widget/grouplist/QMUICommonListItemView;Landroid/view/View$OnClickListener;)Lcom/qmuiteam/qmui/widget/grouplist/QMUIGroupListView$Section;

    move-result-object v1

    const-string/jumbo v2, "\u5e94\u7528\u7248\u672c"

    iget-object v4, p0, Lcn/mhook/mhook/CustomPopup;->appVer:Ljava/lang/String;

    .line 38
    invoke-direct {p0, v0, v2, v4}, Lcn/mhook/mhook/CustomPopup;->getQMUICommonListItemView(Lcom/qmuiteam/qmui/widget/grouplist/QMUIGroupListView;Ljava/lang/String;Ljava/lang/String;)Lcom/qmuiteam/qmui/widget/grouplist/QMUICommonListItemView;

    move-result-object v2

    invoke-virtual {v1, v2, v3}, Lcom/qmuiteam/qmui/widget/grouplist/QMUIGroupListView$Section;->addItemView(Lcom/qmuiteam/qmui/widget/grouplist/QMUICommonListItemView;Landroid/view/View$OnClickListener;)Lcom/qmuiteam/qmui/widget/grouplist/QMUIGroupListView$Section;

    move-result-object v1

    .line 39
    invoke-virtual {v1, v0}, Lcom/qmuiteam/qmui/widget/grouplist/QMUIGroupListView$Section;->addTo(Lcom/qmuiteam/qmui/widget/grouplist/QMUIGroupListView;)V

    return-void
.end method
