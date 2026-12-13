.class public Lcom/lxj/xpopup/impl/InputConfirmPopupView;
.super Lcom/lxj/xpopup/impl/ConfirmPopupView;
.source "InputConfirmPopupView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field cancelListener:Lcom/lxj/xpopup/interfaces/OnCancelListener;

.field et_input:Landroidx/appcompat/widget/AppCompatEditText;

.field inputConfirmListener:Lcom/lxj/xpopup/interfaces/OnInputConfirmListener;

.field public inputContent:Ljava/lang/CharSequence;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 23
    invoke-direct {p0, p1}, Lcom/lxj/xpopup/impl/ConfirmPopupView;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method protected applyPrimary()V
    .locals 2

    .line 58
    invoke-super {p0}, Lcom/lxj/xpopup/impl/ConfirmPopupView;->applyPrimaryColor()V

    .line 59
    iget-object v0, p0, Lcom/lxj/xpopup/impl/InputConfirmPopupView;->et_input:Landroidx/appcompat/widget/AppCompatEditText;

    invoke-static {}, Lcom/lxj/xpopup/XPopup;->getPrimaryColor()I

    move-result v1

    invoke-static {v0, v1}, Lcom/lxj/xpopup/util/XPopupUtils;->setCursorDrawableColor(Landroid/widget/EditText;I)V

    .line 60
    iget-object v0, p0, Lcom/lxj/xpopup/impl/InputConfirmPopupView;->et_input:Landroidx/appcompat/widget/AppCompatEditText;

    new-instance v1, Lcom/lxj/xpopup/impl/InputConfirmPopupView$1;

    invoke-direct {v1, p0}, Lcom/lxj/xpopup/impl/InputConfirmPopupView$1;-><init>(Lcom/lxj/xpopup/impl/InputConfirmPopupView;)V

    invoke-virtual {v0, v1}, Landroidx/appcompat/widget/AppCompatEditText;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public bridge synthetic bindLayout(I)Lcom/lxj/xpopup/impl/ConfirmPopupView;
    .locals 0

    .line 20
    invoke-virtual {p0, p1}, Lcom/lxj/xpopup/impl/InputConfirmPopupView;->bindLayout(I)Lcom/lxj/xpopup/impl/InputConfirmPopupView;

    move-result-object p1

    return-object p1
.end method

.method public bindLayout(I)Lcom/lxj/xpopup/impl/InputConfirmPopupView;
    .locals 0

    .line 32
    iput p1, p0, Lcom/lxj/xpopup/impl/InputConfirmPopupView;->bindLayoutId:I

    return-object p0
.end method

.method public getEditText()Landroidx/appcompat/widget/AppCompatEditText;
    .locals 1

    .line 54
    iget-object v0, p0, Lcom/lxj/xpopup/impl/InputConfirmPopupView;->et_input:Landroidx/appcompat/widget/AppCompatEditText;

    return-object v0
.end method

.method protected initPopupContent()V
    .locals 2

    .line 40
    invoke-super {p0}, Lcom/lxj/xpopup/impl/ConfirmPopupView;->initPopupContent()V

    .line 41
    sget v0, Lcom/lxj/xpopup/R$id;->et_input:I

    invoke-virtual {p0, v0}, Lcom/lxj/xpopup/impl/InputConfirmPopupView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/appcompat/widget/AppCompatEditText;

    iput-object v0, p0, Lcom/lxj/xpopup/impl/InputConfirmPopupView;->et_input:Landroidx/appcompat/widget/AppCompatEditText;

    const/4 v1, 0x0

    .line 42
    invoke-virtual {v0, v1}, Landroidx/appcompat/widget/AppCompatEditText;->setVisibility(I)V

    .line 43
    iget-object v0, p0, Lcom/lxj/xpopup/impl/InputConfirmPopupView;->hint:Ljava/lang/CharSequence;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 44
    iget-object v0, p0, Lcom/lxj/xpopup/impl/InputConfirmPopupView;->et_input:Landroidx/appcompat/widget/AppCompatEditText;

    iget-object v1, p0, Lcom/lxj/xpopup/impl/InputConfirmPopupView;->hint:Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroidx/appcompat/widget/AppCompatEditText;->setHint(Ljava/lang/CharSequence;)V

    .line 46
    :cond_0
    iget-object v0, p0, Lcom/lxj/xpopup/impl/InputConfirmPopupView;->inputContent:Ljava/lang/CharSequence;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 47
    iget-object v0, p0, Lcom/lxj/xpopup/impl/InputConfirmPopupView;->et_input:Landroidx/appcompat/widget/AppCompatEditText;

    iget-object v1, p0, Lcom/lxj/xpopup/impl/InputConfirmPopupView;->inputContent:Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroidx/appcompat/widget/AppCompatEditText;->setText(Ljava/lang/CharSequence;)V

    .line 48
    iget-object v0, p0, Lcom/lxj/xpopup/impl/InputConfirmPopupView;->et_input:Landroidx/appcompat/widget/AppCompatEditText;

    iget-object v1, p0, Lcom/lxj/xpopup/impl/InputConfirmPopupView;->inputContent:Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    invoke-virtual {v0, v1}, Landroidx/appcompat/widget/AppCompatEditText;->setSelection(I)V

    .line 50
    :cond_1
    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/InputConfirmPopupView;->applyPrimary()V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 80
    iget-object v0, p0, Lcom/lxj/xpopup/impl/InputConfirmPopupView;->tv_cancel:Landroid/widget/TextView;

    if-ne p1, v0, :cond_1

    .line 81
    iget-object p1, p0, Lcom/lxj/xpopup/impl/InputConfirmPopupView;->cancelListener:Lcom/lxj/xpopup/interfaces/OnCancelListener;

    if-eqz p1, :cond_0

    invoke-interface {p1}, Lcom/lxj/xpopup/interfaces/OnCancelListener;->onCancel()V

    .line 82
    :cond_0
    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/InputConfirmPopupView;->dismiss()V

    return-void

    .line 83
    :cond_1
    iget-object v0, p0, Lcom/lxj/xpopup/impl/InputConfirmPopupView;->tv_confirm:Landroid/widget/TextView;

    if-ne p1, v0, :cond_3

    .line 84
    iget-object p1, p0, Lcom/lxj/xpopup/impl/InputConfirmPopupView;->inputConfirmListener:Lcom/lxj/xpopup/interfaces/OnInputConfirmListener;

    if-eqz p1, :cond_2

    iget-object v0, p0, Lcom/lxj/xpopup/impl/InputConfirmPopupView;->et_input:Landroidx/appcompat/widget/AppCompatEditText;

    invoke-virtual {v0}, Landroidx/appcompat/widget/AppCompatEditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Lcom/lxj/xpopup/interfaces/OnInputConfirmListener;->onConfirm(Ljava/lang/String;)V

    .line 85
    :cond_2
    iget-object p1, p0, Lcom/lxj/xpopup/impl/InputConfirmPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object p1, p1, Lcom/lxj/xpopup/core/PopupInfo;->autoDismiss:Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_3

    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/InputConfirmPopupView;->dismiss()V

    :cond_3
    return-void
.end method

.method public setListener(Lcom/lxj/xpopup/interfaces/OnInputConfirmListener;Lcom/lxj/xpopup/interfaces/OnCancelListener;)V
    .locals 0

    .line 74
    iput-object p2, p0, Lcom/lxj/xpopup/impl/InputConfirmPopupView;->cancelListener:Lcom/lxj/xpopup/interfaces/OnCancelListener;

    .line 75
    iput-object p1, p0, Lcom/lxj/xpopup/impl/InputConfirmPopupView;->inputConfirmListener:Lcom/lxj/xpopup/interfaces/OnInputConfirmListener;

    return-void
.end method
