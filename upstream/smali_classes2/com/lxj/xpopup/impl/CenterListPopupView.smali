.class public Lcom/lxj/xpopup/impl/CenterListPopupView;
.super Lcom/lxj/xpopup/core/CenterPopupView;
.source "CenterListPopupView.java"


# instance fields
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

    .line 32
    invoke-direct {p0, p1}, Lcom/lxj/xpopup/core/CenterPopupView;-><init>(Landroid/content/Context;)V

    const/4 p1, -0x1

    .line 147
    iput p1, p0, Lcom/lxj/xpopup/impl/CenterListPopupView;->checkedPosition:I

    return-void
.end method

.method static synthetic access$000(Lcom/lxj/xpopup/impl/CenterListPopupView;)I
    .locals 0

    .line 27
    iget p0, p0, Lcom/lxj/xpopup/impl/CenterListPopupView;->bindItemLayoutId:I

    return p0
.end method

.method static synthetic access$100(Lcom/lxj/xpopup/impl/CenterListPopupView;)Lcom/lxj/xpopup/interfaces/OnSelectListener;
    .locals 0

    .line 27
    iget-object p0, p0, Lcom/lxj/xpopup/impl/CenterListPopupView;->selectListener:Lcom/lxj/xpopup/interfaces/OnSelectListener;

    return-object p0
.end method


# virtual methods
.method protected applyDarkTheme()V
    .locals 3

    .line 124
    invoke-super {p0}, Lcom/lxj/xpopup/core/CenterPopupView;->applyDarkTheme()V

    .line 125
    iget-object v0, p0, Lcom/lxj/xpopup/impl/CenterListPopupView;->tv_title:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/CenterListPopupView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/lxj/xpopup/R$color;->_xpopup_white_color:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 126
    iget-object v0, p0, Lcom/lxj/xpopup/impl/CenterListPopupView;->tv_title:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    sget v1, Lcom/lxj/xpopup/R$drawable;->_xpopup_round3_dark_bg:I

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setBackgroundResource(I)V

    .line 127
    sget v0, Lcom/lxj/xpopup/R$id;->xpopup_divider:I

    invoke-virtual {p0, v0}, Lcom/lxj/xpopup/impl/CenterListPopupView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/CenterListPopupView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/lxj/xpopup/R$color;->_xpopup_list_dark_divider:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    return-void
.end method

.method public bindItemLayout(I)Lcom/lxj/xpopup/impl/CenterListPopupView;
    .locals 0

    .line 53
    iput p1, p0, Lcom/lxj/xpopup/impl/CenterListPopupView;->bindItemLayoutId:I

    return-object p0
.end method

.method public bindLayout(I)Lcom/lxj/xpopup/impl/CenterListPopupView;
    .locals 0

    .line 42
    iput p1, p0, Lcom/lxj/xpopup/impl/CenterListPopupView;->bindLayoutId:I

    return-object p0
.end method

.method protected getImplLayoutId()I
    .locals 1

    .line 59
    iget v0, p0, Lcom/lxj/xpopup/impl/CenterListPopupView;->bindLayoutId:I

    if-nez v0, :cond_0

    sget v0, Lcom/lxj/xpopup/R$layout;->_xpopup_center_impl_list:I

    return v0

    :cond_0
    iget v0, p0, Lcom/lxj/xpopup/impl/CenterListPopupView;->bindLayoutId:I

    return v0
.end method

.method protected getMaxWidth()I
    .locals 2

    .line 162
    iget-object v0, p0, Lcom/lxj/xpopup/impl/CenterListPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->maxWidth:I

    if-nez v0, :cond_0

    invoke-super {p0}, Lcom/lxj/xpopup/core/CenterPopupView;->getMaxWidth()I

    move-result v0

    int-to-float v0, v0

    const v1, 0x3f4ccccd    # 0.8f

    mul-float/2addr v0, v1

    float-to-int v0, v0

    return v0

    .line 163
    :cond_0
    iget-object v0, p0, Lcom/lxj/xpopup/impl/CenterListPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->maxWidth:I

    return v0
.end method

.method protected initPopupContent()V
    .locals 3

    .line 64
    invoke-super {p0}, Lcom/lxj/xpopup/core/CenterPopupView;->initPopupContent()V

    .line 65
    sget v0, Lcom/lxj/xpopup/R$id;->recyclerView:I

    invoke-virtual {p0, v0}, Lcom/lxj/xpopup/impl/CenterListPopupView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/lxj/xpopup/widget/VerticalRecyclerView;

    iput-object v0, p0, Lcom/lxj/xpopup/impl/CenterListPopupView;->recyclerView:Lcom/lxj/xpopup/widget/VerticalRecyclerView;

    .line 66
    iget-object v1, p0, Lcom/lxj/xpopup/impl/CenterListPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-boolean v1, v1, Lcom/lxj/xpopup/core/PopupInfo;->isDarkTheme:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/lxj/xpopup/widget/VerticalRecyclerView;->setupDivider(Ljava/lang/Boolean;)V

    .line 67
    sget v0, Lcom/lxj/xpopup/R$id;->tv_title:I

    invoke-virtual {p0, v0}, Lcom/lxj/xpopup/impl/CenterListPopupView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/lxj/xpopup/impl/CenterListPopupView;->tv_title:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    .line 70
    iget-object v0, p0, Lcom/lxj/xpopup/impl/CenterListPopupView;->title:Ljava/lang/CharSequence;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 71
    iget-object v0, p0, Lcom/lxj/xpopup/impl/CenterListPopupView;->tv_title:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 72
    sget v0, Lcom/lxj/xpopup/R$id;->xpopup_divider:I

    invoke-virtual {p0, v0}, Lcom/lxj/xpopup/impl/CenterListPopupView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 74
    :cond_0
    iget-object v0, p0, Lcom/lxj/xpopup/impl/CenterListPopupView;->tv_title:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/lxj/xpopup/impl/CenterListPopupView;->title:Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 78
    :cond_1
    :goto_0
    new-instance v0, Lcom/lxj/xpopup/impl/CenterListPopupView$1;

    iget-object v1, p0, Lcom/lxj/xpopup/impl/CenterListPopupView;->data:[Ljava/lang/String;

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    iget v2, p0, Lcom/lxj/xpopup/impl/CenterListPopupView;->bindItemLayoutId:I

    if-nez v2, :cond_2

    sget v2, Lcom/lxj/xpopup/R$layout;->_xpopup_adapter_text_match:I

    goto :goto_1

    :cond_2
    iget v2, p0, Lcom/lxj/xpopup/impl/CenterListPopupView;->bindItemLayoutId:I

    :goto_1
    invoke-direct {v0, p0, v1, v2}, Lcom/lxj/xpopup/impl/CenterListPopupView$1;-><init>(Lcom/lxj/xpopup/impl/CenterListPopupView;Ljava/util/List;I)V

    .line 103
    new-instance v1, Lcom/lxj/xpopup/impl/CenterListPopupView$2;

    invoke-direct {v1, p0, v0}, Lcom/lxj/xpopup/impl/CenterListPopupView$2;-><init>(Lcom/lxj/xpopup/impl/CenterListPopupView;Lcom/lxj/easyadapter/EasyAdapter;)V

    invoke-virtual {v0, v1}, Lcom/lxj/easyadapter/EasyAdapter;->setOnItemClickListener(Lcom/lxj/easyadapter/MultiItemTypeAdapter$OnItemClickListener;)V

    .line 117
    iget-object v1, p0, Lcom/lxj/xpopup/impl/CenterListPopupView;->recyclerView:Lcom/lxj/xpopup/widget/VerticalRecyclerView;

    invoke-virtual {v1, v0}, Lcom/lxj/xpopup/widget/VerticalRecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 118
    iget v0, p0, Lcom/lxj/xpopup/impl/CenterListPopupView;->bindLayoutId:I

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/lxj/xpopup/impl/CenterListPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-boolean v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->isDarkTheme:Z

    if-eqz v0, :cond_3

    .line 119
    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/CenterListPopupView;->applyDarkTheme()V

    :cond_3
    return-void
.end method

.method public setCheckedPosition(I)Lcom/lxj/xpopup/impl/CenterListPopupView;
    .locals 0

    .line 156
    iput p1, p0, Lcom/lxj/xpopup/impl/CenterListPopupView;->checkedPosition:I

    return-object p0
.end method

.method public setOnSelectListener(Lcom/lxj/xpopup/interfaces/OnSelectListener;)Lcom/lxj/xpopup/impl/CenterListPopupView;
    .locals 0

    .line 143
    iput-object p1, p0, Lcom/lxj/xpopup/impl/CenterListPopupView;->selectListener:Lcom/lxj/xpopup/interfaces/OnSelectListener;

    return-object p0
.end method

.method public setStringData(Ljava/lang/CharSequence;[Ljava/lang/String;[I)Lcom/lxj/xpopup/impl/CenterListPopupView;
    .locals 0

    .line 134
    iput-object p1, p0, Lcom/lxj/xpopup/impl/CenterListPopupView;->title:Ljava/lang/CharSequence;

    .line 135
    iput-object p2, p0, Lcom/lxj/xpopup/impl/CenterListPopupView;->data:[Ljava/lang/String;

    .line 136
    iput-object p3, p0, Lcom/lxj/xpopup/impl/CenterListPopupView;->iconIds:[I

    return-object p0
.end method
