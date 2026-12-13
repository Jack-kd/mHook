.class public Lcn/mhook/fragment/me/MeFragment;
.super Lcom/qmuiteam/qmui/arch/QMUIFragment;
.source "MeFragment.java"


# instance fields
.field private root:Landroid/view/View;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;-><init>()V

    return-void
.end method

.method private initGroupList()V
    .locals 6

    .line 28
    iget-object v0, p0, Lcn/mhook/fragment/me/MeFragment;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->groupListView:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/qmuiteam/qmui/widget/grouplist/QMUIGroupListView;

    .line 29
    const-string/jumbo v1, "\u6211\u7684\u914d\u7f6e"

    invoke-virtual {v0, v1}, Lcom/qmuiteam/qmui/widget/grouplist/QMUIGroupListView;->createItemView(Ljava/lang/CharSequence;)Lcom/qmuiteam/qmui/widget/grouplist/QMUICommonListItemView;

    move-result-object v1

    const/4 v2, 0x1

    .line 30
    invoke-virtual {v1, v2}, Lcom/qmuiteam/qmui/widget/grouplist/QMUICommonListItemView;->setAccessoryType(I)V

    .line 31
    const-string/jumbo v3, "\u8d26\u6237\u8bbe\u7f6e"

    invoke-virtual {v0, v3}, Lcom/qmuiteam/qmui/widget/grouplist/QMUIGroupListView;->createItemView(Ljava/lang/CharSequence;)Lcom/qmuiteam/qmui/widget/grouplist/QMUICommonListItemView;

    move-result-object v3

    .line 32
    invoke-virtual {v3, v2}, Lcom/qmuiteam/qmui/widget/grouplist/QMUICommonListItemView;->setAccessoryType(I)V

    .line 33
    const-string/jumbo v4, "\u8f6f\u4ef6\u8bbe\u7f6e"

    invoke-virtual {v0, v4}, Lcom/qmuiteam/qmui/widget/grouplist/QMUIGroupListView;->createItemView(Ljava/lang/CharSequence;)Lcom/qmuiteam/qmui/widget/grouplist/QMUICommonListItemView;

    move-result-object v4

    const/4 v5, 0x0

    .line 34
    invoke-virtual {v4, v5}, Lcom/qmuiteam/qmui/widget/grouplist/QMUICommonListItemView;->setTipPosition(I)V

    .line 35
    invoke-virtual {v4, v2}, Lcom/qmuiteam/qmui/widget/grouplist/QMUICommonListItemView;->showRedDot(Z)V

    .line 36
    invoke-virtual {v4, v2}, Lcom/qmuiteam/qmui/widget/grouplist/QMUICommonListItemView;->setAccessoryType(I)V

    .line 37
    invoke-virtual {p0}, Lcn/mhook/fragment/me/MeFragment;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/qmuiteam/qmui/widget/grouplist/QMUIGroupListView;->newSection(Landroid/content/Context;)Lcom/qmuiteam/qmui/widget/grouplist/QMUIGroupListView$Section;

    move-result-object v2

    const/4 v5, 0x0

    .line 38
    invoke-virtual {v2, v1, v5}, Lcom/qmuiteam/qmui/widget/grouplist/QMUIGroupListView$Section;->addItemView(Lcom/qmuiteam/qmui/widget/grouplist/QMUICommonListItemView;Landroid/view/View$OnClickListener;)Lcom/qmuiteam/qmui/widget/grouplist/QMUIGroupListView$Section;

    move-result-object v1

    .line 39
    invoke-virtual {v1, v3, v5}, Lcom/qmuiteam/qmui/widget/grouplist/QMUIGroupListView$Section;->addItemView(Lcom/qmuiteam/qmui/widget/grouplist/QMUICommonListItemView;Landroid/view/View$OnClickListener;)Lcom/qmuiteam/qmui/widget/grouplist/QMUIGroupListView$Section;

    move-result-object v1

    .line 40
    invoke-virtual {v1, v4, v5}, Lcom/qmuiteam/qmui/widget/grouplist/QMUIGroupListView$Section;->addItemView(Lcom/qmuiteam/qmui/widget/grouplist/QMUICommonListItemView;Landroid/view/View$OnClickListener;)Lcom/qmuiteam/qmui/widget/grouplist/QMUIGroupListView$Section;

    move-result-object v1

    .line 41
    invoke-virtual {v1, v0}, Lcom/qmuiteam/qmui/widget/grouplist/QMUIGroupListView$Section;->addTo(Lcom/qmuiteam/qmui/widget/grouplist/QMUIGroupListView;)V

    return-void
.end method


# virtual methods
.method protected onCreateView()Landroid/view/View;
    .locals 3

    .line 22
    invoke-virtual {p0}, Lcn/mhook/fragment/me/MeFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcn/mhook/mhook/R$layout;->fragment_me:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcn/mhook/fragment/me/MeFragment;->root:Landroid/view/View;

    .line 23
    invoke-direct {p0}, Lcn/mhook/fragment/me/MeFragment;->initGroupList()V

    .line 24
    iget-object v0, p0, Lcn/mhook/fragment/me/MeFragment;->root:Landroid/view/View;

    return-object v0
.end method
