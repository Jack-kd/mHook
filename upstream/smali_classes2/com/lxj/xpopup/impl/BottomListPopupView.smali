.class public Lcom/lxj/xpopup/impl/BottomListPopupView;
.super Lcom/lxj/xpopup/core/BottomPopupView;
.source "BottomListPopupView.java"


# instance fields
.field protected bindItemLayoutId:I

.field protected bindLayoutId:I

.field checkedPosition:I

.field data:[Ljava/lang/String;

.field iconIds:[I

.field recyclerView:Lcom/lxj/xpopup/widget/VerticalRecyclerView;

.field private selectListener:Lcom/lxj/xpopup/interfaces/OnSelectListener;

.field title:Ljava/lang/CharSequence;

.field tv_title:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 34
    invoke-direct {p0, p1}, Lcom/lxj/xpopup/core/BottomPopupView;-><init>(Landroid/content/Context;)V

    const/4 p1, -0x1

    .line 156
    iput p1, p0, Lcom/lxj/xpopup/impl/BottomListPopupView;->checkedPosition:I

    return-void
.end method

.method static synthetic access$000(Lcom/lxj/xpopup/impl/BottomListPopupView;)Lcom/lxj/xpopup/interfaces/OnSelectListener;
    .locals 0

    .line 27
    iget-object p0, p0, Lcom/lxj/xpopup/impl/BottomListPopupView;->selectListener:Lcom/lxj/xpopup/interfaces/OnSelectListener;

    return-object p0
.end method


# virtual methods
.method protected applyDarkTheme()V
    .locals 3

    .line 130
    invoke-super {p0}, Lcom/lxj/xpopup/core/BottomPopupView;->applyDarkTheme()V

    .line 131
    iget-object v0, p0, Lcom/lxj/xpopup/impl/BottomListPopupView;->tv_title:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/BottomListPopupView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/lxj/xpopup/R$color;->_xpopup_white_color:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 132
    iget-object v0, p0, Lcom/lxj/xpopup/impl/BottomListPopupView;->tv_title:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    sget v1, Lcom/lxj/xpopup/R$drawable;->_xpopup_round3_dark_bg:I

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setBackgroundResource(I)V

    .line 133
    sget v0, Lcom/lxj/xpopup/R$id;->xpopup_divider:I

    invoke-virtual {p0, v0}, Lcom/lxj/xpopup/impl/BottomListPopupView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 134
    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/BottomListPopupView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/lxj/xpopup/R$color;->_xpopup_list_dark_divider:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    .line 133
    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    return-void
.end method

.method public bindItemLayout(I)Lcom/lxj/xpopup/impl/BottomListPopupView;
    .locals 0

    .line 55
    iput p1, p0, Lcom/lxj/xpopup/impl/BottomListPopupView;->bindItemLayoutId:I

    return-object p0
.end method

.method public bindLayout(I)Lcom/lxj/xpopup/impl/BottomListPopupView;
    .locals 0

    .line 44
    iput p1, p0, Lcom/lxj/xpopup/impl/BottomListPopupView;->bindLayoutId:I

    return-object p0
.end method

.method protected getImplLayoutId()I
    .locals 1

    .line 61
    iget v0, p0, Lcom/lxj/xpopup/impl/BottomListPopupView;->bindLayoutId:I

    if-nez v0, :cond_0

    sget v0, Lcom/lxj/xpopup/R$layout;->_xpopup_center_impl_list:I

    :cond_0
    return v0
.end method

.method protected initPopupContent()V
    .locals 3

    .line 66
    invoke-super {p0}, Lcom/lxj/xpopup/core/BottomPopupView;->initPopupContent()V

    .line 67
    sget v0, Lcom/lxj/xpopup/R$id;->recyclerView:I

    invoke-virtual {p0, v0}, Lcom/lxj/xpopup/impl/BottomListPopupView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/lxj/xpopup/widget/VerticalRecyclerView;

    iput-object v0, p0, Lcom/lxj/xpopup/impl/BottomListPopupView;->recyclerView:Lcom/lxj/xpopup/widget/VerticalRecyclerView;

    .line 68
    iget-object v1, p0, Lcom/lxj/xpopup/impl/BottomListPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-boolean v1, v1, Lcom/lxj/xpopup/core/PopupInfo;->isDarkTheme:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/lxj/xpopup/widget/VerticalRecyclerView;->setupDivider(Ljava/lang/Boolean;)V

    .line 69
    sget v0, Lcom/lxj/xpopup/R$id;->tv_title:I

    invoke-virtual {p0, v0}, Lcom/lxj/xpopup/impl/BottomListPopupView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/lxj/xpopup/impl/BottomListPopupView;->tv_title:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    .line 72
    iget-object v0, p0, Lcom/lxj/xpopup/impl/BottomListPopupView;->title:Ljava/lang/CharSequence;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 73
    iget-object v0, p0, Lcom/lxj/xpopup/impl/BottomListPopupView;->tv_title:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 74
    sget v0, Lcom/lxj/xpopup/R$id;->xpopup_divider:I

    invoke-virtual {p0, v0}, Lcom/lxj/xpopup/impl/BottomListPopupView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 76
    :cond_0
    iget-object v0, p0, Lcom/lxj/xpopup/impl/BottomListPopupView;->tv_title:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/lxj/xpopup/impl/BottomListPopupView;->title:Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 80
    :cond_1
    :goto_0
    new-instance v0, Lcom/lxj/xpopup/impl/BottomListPopupView$1;

    iget-object v1, p0, Lcom/lxj/xpopup/impl/BottomListPopupView;->data:[Ljava/lang/String;

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    iget v2, p0, Lcom/lxj/xpopup/impl/BottomListPopupView;->bindItemLayoutId:I

    if-nez v2, :cond_2

    sget v2, Lcom/lxj/xpopup/R$layout;->_xpopup_adapter_text_match:I

    :cond_2
    invoke-direct {v0, p0, v1, v2}, Lcom/lxj/xpopup/impl/BottomListPopupView$1;-><init>(Lcom/lxj/xpopup/impl/BottomListPopupView;Ljava/util/List;I)V

    .line 105
    new-instance v1, Lcom/lxj/xpopup/impl/BottomListPopupView$2;

    invoke-direct {v1, p0, v0}, Lcom/lxj/xpopup/impl/BottomListPopupView$2;-><init>(Lcom/lxj/xpopup/impl/BottomListPopupView;Lcom/lxj/easyadapter/EasyAdapter;)V

    invoke-virtual {v0, v1}, Lcom/lxj/easyadapter/EasyAdapter;->setOnItemClickListener(Lcom/lxj/easyadapter/MultiItemTypeAdapter$OnItemClickListener;)V

    .line 123
    iget-object v1, p0, Lcom/lxj/xpopup/impl/BottomListPopupView;->recyclerView:Lcom/lxj/xpopup/widget/VerticalRecyclerView;

    invoke-virtual {v1, v0}, Lcom/lxj/xpopup/widget/VerticalRecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 124
    iget v0, p0, Lcom/lxj/xpopup/impl/BottomListPopupView;->bindLayoutId:I

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/lxj/xpopup/impl/BottomListPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-boolean v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->isDarkTheme:Z

    if-eqz v0, :cond_3

    .line 125
    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/BottomListPopupView;->applyDarkTheme()V

    :cond_3
    return-void
.end method

.method public setCheckedPosition(I)Lcom/lxj/xpopup/impl/BottomListPopupView;
    .locals 0

    .line 165
    iput p1, p0, Lcom/lxj/xpopup/impl/BottomListPopupView;->checkedPosition:I

    return-object p0
.end method

.method public setOnSelectListener(Lcom/lxj/xpopup/interfaces/OnSelectListener;)Lcom/lxj/xpopup/impl/BottomListPopupView;
    .locals 0

    .line 152
    iput-object p1, p0, Lcom/lxj/xpopup/impl/BottomListPopupView;->selectListener:Lcom/lxj/xpopup/interfaces/OnSelectListener;

    return-object p0
.end method

.method public setStringData(Ljava/lang/CharSequence;[Ljava/lang/String;[I)Lcom/lxj/xpopup/impl/BottomListPopupView;
    .locals 0

    .line 143
    iput-object p1, p0, Lcom/lxj/xpopup/impl/BottomListPopupView;->title:Ljava/lang/CharSequence;

    .line 144
    iput-object p2, p0, Lcom/lxj/xpopup/impl/BottomListPopupView;->data:[Ljava/lang/String;

    .line 145
    iput-object p3, p0, Lcom/lxj/xpopup/impl/BottomListPopupView;->iconIds:[I

    return-object p0
.end method
