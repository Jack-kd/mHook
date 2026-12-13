.class public Lcom/lxj/xpopup/impl/AttachListPopupView;
.super Lcom/lxj/xpopup/core/AttachPopupView;
.source "AttachListPopupView.java"


# instance fields
.field protected bindItemLayoutId:I

.field protected bindLayoutId:I

.field data:[Ljava/lang/String;

.field iconIds:[I

.field recyclerView:Lcom/lxj/xpopup/widget/VerticalRecyclerView;

.field private selectListener:Lcom/lxj/xpopup/interfaces/OnSelectListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 29
    invoke-direct {p0, p1}, Lcom/lxj/xpopup/core/AttachPopupView;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$000(Lcom/lxj/xpopup/impl/AttachListPopupView;)Lcom/lxj/xpopup/interfaces/OnSelectListener;
    .locals 0

    .line 23
    iget-object p0, p0, Lcom/lxj/xpopup/impl/AttachListPopupView;->selectListener:Lcom/lxj/xpopup/interfaces/OnSelectListener;

    return-object p0
.end method


# virtual methods
.method protected applyDarkTheme()V
    .locals 3

    .line 96
    invoke-super {p0}, Lcom/lxj/xpopup/core/AttachPopupView;->applyDarkTheme()V

    .line 97
    iget-object v0, p0, Lcom/lxj/xpopup/impl/AttachListPopupView;->recyclerView:Lcom/lxj/xpopup/widget/VerticalRecyclerView;

    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/AttachListPopupView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/lxj/xpopup/R$color;->_xpopup_dark_color:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/lxj/xpopup/widget/VerticalRecyclerView;->setBackgroundColor(I)V

    return-void
.end method

.method public bindItemLayout(I)Lcom/lxj/xpopup/impl/AttachListPopupView;
    .locals 0

    .line 50
    iput p1, p0, Lcom/lxj/xpopup/impl/AttachListPopupView;->bindItemLayoutId:I

    return-object p0
.end method

.method public bindLayout(I)Lcom/lxj/xpopup/impl/AttachListPopupView;
    .locals 0

    .line 39
    iput p1, p0, Lcom/lxj/xpopup/impl/AttachListPopupView;->bindLayoutId:I

    return-object p0
.end method

.method protected getImplLayoutId()I
    .locals 1

    .line 56
    iget v0, p0, Lcom/lxj/xpopup/impl/AttachListPopupView;->bindLayoutId:I

    if-nez v0, :cond_0

    sget v0, Lcom/lxj/xpopup/R$layout;->_xpopup_attach_impl_list:I

    :cond_0
    return v0
.end method

.method protected initPopupContent()V
    .locals 3

    .line 61
    invoke-super {p0}, Lcom/lxj/xpopup/core/AttachPopupView;->initPopupContent()V

    .line 62
    sget v0, Lcom/lxj/xpopup/R$id;->recyclerView:I

    invoke-virtual {p0, v0}, Lcom/lxj/xpopup/impl/AttachListPopupView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/lxj/xpopup/widget/VerticalRecyclerView;

    iput-object v0, p0, Lcom/lxj/xpopup/impl/AttachListPopupView;->recyclerView:Lcom/lxj/xpopup/widget/VerticalRecyclerView;

    .line 63
    iget-object v1, p0, Lcom/lxj/xpopup/impl/AttachListPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-boolean v1, v1, Lcom/lxj/xpopup/core/PopupInfo;->isDarkTheme:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/lxj/xpopup/widget/VerticalRecyclerView;->setupDivider(Ljava/lang/Boolean;)V

    .line 64
    new-instance v0, Lcom/lxj/xpopup/impl/AttachListPopupView$1;

    iget-object v1, p0, Lcom/lxj/xpopup/impl/AttachListPopupView;->data:[Ljava/lang/String;

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    iget v2, p0, Lcom/lxj/xpopup/impl/AttachListPopupView;->bindItemLayoutId:I

    if-nez v2, :cond_0

    sget v2, Lcom/lxj/xpopup/R$layout;->_xpopup_adapter_text:I

    :cond_0
    invoke-direct {v0, p0, v1, v2}, Lcom/lxj/xpopup/impl/AttachListPopupView$1;-><init>(Lcom/lxj/xpopup/impl/AttachListPopupView;Ljava/util/List;I)V

    .line 79
    new-instance v1, Lcom/lxj/xpopup/impl/AttachListPopupView$2;

    invoke-direct {v1, p0, v0}, Lcom/lxj/xpopup/impl/AttachListPopupView$2;-><init>(Lcom/lxj/xpopup/impl/AttachListPopupView;Lcom/lxj/easyadapter/EasyAdapter;)V

    invoke-virtual {v0, v1}, Lcom/lxj/easyadapter/EasyAdapter;->setOnItemClickListener(Lcom/lxj/easyadapter/MultiItemTypeAdapter$OnItemClickListener;)V

    .line 88
    iget-object v1, p0, Lcom/lxj/xpopup/impl/AttachListPopupView;->recyclerView:Lcom/lxj/xpopup/widget/VerticalRecyclerView;

    invoke-virtual {v1, v0}, Lcom/lxj/xpopup/widget/VerticalRecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 89
    iget v0, p0, Lcom/lxj/xpopup/impl/AttachListPopupView;->bindLayoutId:I

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/lxj/xpopup/impl/AttachListPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-boolean v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->isDarkTheme:Z

    if-eqz v0, :cond_1

    .line 90
    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/AttachListPopupView;->applyDarkTheme()V

    :cond_1
    return-void
.end method

.method public setOffsetXAndY(II)Lcom/lxj/xpopup/impl/AttachListPopupView;
    .locals 1

    .line 110
    iget v0, p0, Lcom/lxj/xpopup/impl/AttachListPopupView;->defaultOffsetX:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/lxj/xpopup/impl/AttachListPopupView;->defaultOffsetX:I

    .line 111
    iget p1, p0, Lcom/lxj/xpopup/impl/AttachListPopupView;->defaultOffsetY:I

    add-int/2addr p1, p2

    iput p1, p0, Lcom/lxj/xpopup/impl/AttachListPopupView;->defaultOffsetY:I

    return-object p0
.end method

.method public setOnSelectListener(Lcom/lxj/xpopup/interfaces/OnSelectListener;)Lcom/lxj/xpopup/impl/AttachListPopupView;
    .locals 0

    .line 118
    iput-object p1, p0, Lcom/lxj/xpopup/impl/AttachListPopupView;->selectListener:Lcom/lxj/xpopup/interfaces/OnSelectListener;

    return-object p0
.end method

.method public setStringData([Ljava/lang/String;[I)Lcom/lxj/xpopup/impl/AttachListPopupView;
    .locals 0

    .line 104
    iput-object p1, p0, Lcom/lxj/xpopup/impl/AttachListPopupView;->data:[Ljava/lang/String;

    .line 105
    iput-object p2, p0, Lcom/lxj/xpopup/impl/AttachListPopupView;->iconIds:[I

    return-object p0
.end method
