.class Lcom/lxj/xpopup/impl/AttachListPopupView$1;
.super Lcom/lxj/easyadapter/EasyAdapter;
.source "AttachListPopupView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lxj/xpopup/impl/AttachListPopupView;->initPopupContent()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/lxj/easyadapter/EasyAdapter<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lxj/xpopup/impl/AttachListPopupView;


# direct methods
.method constructor <init>(Lcom/lxj/xpopup/impl/AttachListPopupView;Ljava/util/List;I)V
    .locals 0

    .line 64
    iput-object p1, p0, Lcom/lxj/xpopup/impl/AttachListPopupView$1;->this$0:Lcom/lxj/xpopup/impl/AttachListPopupView;

    invoke-direct {p0, p2, p3}, Lcom/lxj/easyadapter/EasyAdapter;-><init>(Ljava/util/List;I)V

    return-void
.end method


# virtual methods
.method protected bridge synthetic bind(Lcom/lxj/easyadapter/ViewHolder;Ljava/lang/Object;I)V
    .locals 0

    .line 64
    check-cast p2, Ljava/lang/String;

    invoke-virtual {p0, p1, p2, p3}, Lcom/lxj/xpopup/impl/AttachListPopupView$1;->bind(Lcom/lxj/easyadapter/ViewHolder;Ljava/lang/String;I)V

    return-void
.end method

.method protected bind(Lcom/lxj/easyadapter/ViewHolder;Ljava/lang/String;I)V
    .locals 1

    .line 67
    sget v0, Lcom/lxj/xpopup/R$id;->tv_text:I

    invoke-virtual {p1, v0, p2}, Lcom/lxj/easyadapter/ViewHolder;->setText(ILjava/lang/CharSequence;)Lcom/lxj/easyadapter/ViewHolder;

    .line 68
    iget-object p2, p0, Lcom/lxj/xpopup/impl/AttachListPopupView$1;->this$0:Lcom/lxj/xpopup/impl/AttachListPopupView;

    iget-object p2, p2, Lcom/lxj/xpopup/impl/AttachListPopupView;->iconIds:[I

    if-eqz p2, :cond_0

    iget-object p2, p0, Lcom/lxj/xpopup/impl/AttachListPopupView$1;->this$0:Lcom/lxj/xpopup/impl/AttachListPopupView;

    iget-object p2, p2, Lcom/lxj/xpopup/impl/AttachListPopupView;->iconIds:[I

    array-length p2, p2

    if-le p2, p3, :cond_0

    .line 69
    sget p2, Lcom/lxj/xpopup/R$id;->iv_image:I

    invoke-virtual {p1, p2}, Lcom/lxj/easyadapter/ViewHolder;->getView(I)Landroid/view/View;

    move-result-object p2

    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Landroid/view/View;->setVisibility(I)V

    .line 70
    sget p2, Lcom/lxj/xpopup/R$id;->iv_image:I

    invoke-virtual {p1, p2}, Lcom/lxj/easyadapter/ViewHolder;->getView(I)Landroid/view/View;

    move-result-object p2

    iget-object v0, p0, Lcom/lxj/xpopup/impl/AttachListPopupView$1;->this$0:Lcom/lxj/xpopup/impl/AttachListPopupView;

    iget-object v0, v0, Lcom/lxj/xpopup/impl/AttachListPopupView;->iconIds:[I

    aget p3, v0, p3

    invoke-virtual {p2, p3}, Landroid/view/View;->setBackgroundResource(I)V

    goto :goto_0

    .line 72
    :cond_0
    sget p2, Lcom/lxj/xpopup/R$id;->iv_image:I

    invoke-virtual {p1, p2}, Lcom/lxj/easyadapter/ViewHolder;->getView(I)Landroid/view/View;

    move-result-object p2

    const/16 p3, 0x8

    invoke-virtual {p2, p3}, Landroid/view/View;->setVisibility(I)V

    .line 74
    :goto_0
    iget-object p2, p0, Lcom/lxj/xpopup/impl/AttachListPopupView$1;->this$0:Lcom/lxj/xpopup/impl/AttachListPopupView;

    iget p2, p2, Lcom/lxj/xpopup/impl/AttachListPopupView;->bindItemLayoutId:I

    if-nez p2, :cond_1

    iget-object p2, p0, Lcom/lxj/xpopup/impl/AttachListPopupView$1;->this$0:Lcom/lxj/xpopup/impl/AttachListPopupView;

    iget-object p2, p2, Lcom/lxj/xpopup/impl/AttachListPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-boolean p2, p2, Lcom/lxj/xpopup/core/PopupInfo;->isDarkTheme:Z

    if-eqz p2, :cond_1

    .line 75
    sget p2, Lcom/lxj/xpopup/R$id;->tv_text:I

    invoke-virtual {p1, p2}, Lcom/lxj/easyadapter/ViewHolder;->getView(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iget-object p2, p0, Lcom/lxj/xpopup/impl/AttachListPopupView$1;->this$0:Lcom/lxj/xpopup/impl/AttachListPopupView;

    invoke-virtual {p2}, Lcom/lxj/xpopup/impl/AttachListPopupView;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    sget p3, Lcom/lxj/xpopup/R$color;->_xpopup_white_color:I

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getColor(I)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_1
    return-void
.end method
