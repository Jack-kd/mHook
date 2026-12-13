.class Lcom/lxj/xpopup/impl/InputConfirmPopupView$1;
.super Ljava/lang/Object;
.source "InputConfirmPopupView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lxj/xpopup/impl/InputConfirmPopupView;->applyPrimary()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lxj/xpopup/impl/InputConfirmPopupView;


# direct methods
.method constructor <init>(Lcom/lxj/xpopup/impl/InputConfirmPopupView;)V
    .locals 0

    .line 60
    iput-object p1, p0, Lcom/lxj/xpopup/impl/InputConfirmPopupView$1;->this$0:Lcom/lxj/xpopup/impl/InputConfirmPopupView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 63
    iget-object v0, p0, Lcom/lxj/xpopup/impl/InputConfirmPopupView$1;->this$0:Lcom/lxj/xpopup/impl/InputConfirmPopupView;

    invoke-virtual {v0}, Lcom/lxj/xpopup/impl/InputConfirmPopupView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget-object v1, p0, Lcom/lxj/xpopup/impl/InputConfirmPopupView$1;->this$0:Lcom/lxj/xpopup/impl/InputConfirmPopupView;

    iget-object v1, v1, Lcom/lxj/xpopup/impl/InputConfirmPopupView;->et_input:Landroidx/appcompat/widget/AppCompatEditText;

    invoke-virtual {v1}, Landroidx/appcompat/widget/AppCompatEditText;->getMeasuredWidth()I

    move-result v1

    const-string v2, "#888888"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-static {v0, v1, v2}, Lcom/lxj/xpopup/util/XPopupUtils;->createBitmapDrawable(Landroid/content/res/Resources;II)Landroid/graphics/drawable/BitmapDrawable;

    move-result-object v0

    .line 64
    iget-object v1, p0, Lcom/lxj/xpopup/impl/InputConfirmPopupView$1;->this$0:Lcom/lxj/xpopup/impl/InputConfirmPopupView;

    invoke-virtual {v1}, Lcom/lxj/xpopup/impl/InputConfirmPopupView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    iget-object v2, p0, Lcom/lxj/xpopup/impl/InputConfirmPopupView$1;->this$0:Lcom/lxj/xpopup/impl/InputConfirmPopupView;

    iget-object v2, v2, Lcom/lxj/xpopup/impl/InputConfirmPopupView;->et_input:Landroidx/appcompat/widget/AppCompatEditText;

    invoke-virtual {v2}, Landroidx/appcompat/widget/AppCompatEditText;->getMeasuredWidth()I

    move-result v2

    invoke-static {}, Lcom/lxj/xpopup/XPopup;->getPrimaryColor()I

    move-result v3

    invoke-static {v1, v2, v3}, Lcom/lxj/xpopup/util/XPopupUtils;->createBitmapDrawable(Landroid/content/res/Resources;II)Landroid/graphics/drawable/BitmapDrawable;

    move-result-object v1

    .line 65
    iget-object v2, p0, Lcom/lxj/xpopup/impl/InputConfirmPopupView$1;->this$0:Lcom/lxj/xpopup/impl/InputConfirmPopupView;

    iget-object v2, v2, Lcom/lxj/xpopup/impl/InputConfirmPopupView;->et_input:Landroidx/appcompat/widget/AppCompatEditText;

    invoke-static {v0, v1}, Lcom/lxj/xpopup/util/XPopupUtils;->createSelector(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/StateListDrawable;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroidx/appcompat/widget/AppCompatEditText;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method
