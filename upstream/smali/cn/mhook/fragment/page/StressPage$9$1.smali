.class Lcn/mhook/fragment/page/StressPage$9$1;
.super Ljava/lang/Object;
.source "StressPage.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/StressPage$9;->onShow(Landroid/content/DialogInterface;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/fragment/page/StressPage$9;

.field final synthetic val$ok:Landroid/widget/Button;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/StressPage$9;Landroid/widget/Button;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 510
    iput-object p1, p0, Lcn/mhook/fragment/page/StressPage$9$1;->this$1:Lcn/mhook/fragment/page/StressPage$9;

    iput-object p2, p0, Lcn/mhook/fragment/page/StressPage$9$1;->val$ok:Landroid/widget/Button;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 2

    .line 521
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage$9$1;->val$ok:Landroid/widget/Button;

    iget-object v1, p0, Lcn/mhook/fragment/page/StressPage$9$1;->this$1:Lcn/mhook/fragment/page/StressPage$9;

    iget-object v1, v1, Lcn/mhook/fragment/page/StressPage$9;->val$need:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setEnabled(Z)V

    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method
