.class public Lcom/lxj/xpopup/impl/LoadingPopupView;
.super Lcom/lxj/xpopup/core/CenterPopupView;
.source "LoadingPopupView.java"


# instance fields
.field private title:Ljava/lang/CharSequence;

.field private tv_title:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 16
    invoke-direct {p0, p1}, Lcom/lxj/xpopup/core/CenterPopupView;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public bindLayout(I)Lcom/lxj/xpopup/impl/LoadingPopupView;
    .locals 0

    .line 30
    iput p1, p0, Lcom/lxj/xpopup/impl/LoadingPopupView;->bindLayoutId:I

    return-object p0
.end method

.method protected getImplLayoutId()I
    .locals 1

    .line 21
    iget v0, p0, Lcom/lxj/xpopup/impl/LoadingPopupView;->bindLayoutId:I

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/lxj/xpopup/impl/LoadingPopupView;->bindLayoutId:I

    return v0

    :cond_0
    sget v0, Lcom/lxj/xpopup/R$layout;->_xpopup_center_impl_loading:I

    return v0
.end method

.method protected initPopupContent()V
    .locals 1

    .line 36
    invoke-super {p0}, Lcom/lxj/xpopup/core/CenterPopupView;->initPopupContent()V

    .line 37
    sget v0, Lcom/lxj/xpopup/R$id;->tv_title:I

    invoke-virtual {p0, v0}, Lcom/lxj/xpopup/impl/LoadingPopupView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/lxj/xpopup/impl/LoadingPopupView;->tv_title:Landroid/widget/TextView;

    .line 38
    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/LoadingPopupView;->setup()V

    return-void
.end method

.method public setTitle(Ljava/lang/CharSequence;)Lcom/lxj/xpopup/impl/LoadingPopupView;
    .locals 0

    .line 50
    iput-object p1, p0, Lcom/lxj/xpopup/impl/LoadingPopupView;->title:Ljava/lang/CharSequence;

    .line 51
    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/LoadingPopupView;->setup()V

    return-object p0
.end method

.method protected setup()V
    .locals 2

    .line 42
    iget-object v0, p0, Lcom/lxj/xpopup/impl/LoadingPopupView;->title:Ljava/lang/CharSequence;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/lxj/xpopup/impl/LoadingPopupView;->tv_title:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 43
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 44
    iget-object v0, p0, Lcom/lxj/xpopup/impl/LoadingPopupView;->tv_title:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/lxj/xpopup/impl/LoadingPopupView;->title:Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method
