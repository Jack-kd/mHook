.class Lcn/mhook/fragment/page/CloudRegisterPage$1;
.super Ljava/lang/Object;
.source "CloudRegisterPage.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/CloudRegisterPage;->initViews()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/fragment/page/CloudRegisterPage;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/CloudRegisterPage;)V
    .locals 0

    .line 72
    iput-object p1, p0, Lcn/mhook/fragment/page/CloudRegisterPage$1;->this$0:Lcn/mhook/fragment/page/CloudRegisterPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 4

    .line 83
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/mhook/cloud/CloudApi;->normInvite(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 84
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x0

    const/16 v3, 0x10

    if-le v1, v3, :cond_0

    .line 85
    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 87
    :cond_0
    const-string v1, "(.{4})(?=.)"

    const-string v3, "$1-"

    invoke-virtual {v0, v1, v3}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 88
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 89
    iget-object p1, p0, Lcn/mhook/fragment/page/CloudRegisterPage$1;->this$0:Lcn/mhook/fragment/page/CloudRegisterPage;

    invoke-static {p1}, Lcn/mhook/fragment/page/CloudRegisterPage;->-$$Nest$fgetetCode(Lcn/mhook/fragment/page/CloudRegisterPage;)Landroid/widget/EditText;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 90
    iget-object p1, p0, Lcn/mhook/fragment/page/CloudRegisterPage$1;->this$0:Lcn/mhook/fragment/page/CloudRegisterPage;

    invoke-static {p1}, Lcn/mhook/fragment/page/CloudRegisterPage;->-$$Nest$fgetetCode(Lcn/mhook/fragment/page/CloudRegisterPage;)Landroid/widget/EditText;

    move-result-object p1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setSelection(I)V

    .line 92
    :cond_1
    iget-object p1, p0, Lcn/mhook/fragment/page/CloudRegisterPage$1;->this$0:Lcn/mhook/fragment/page/CloudRegisterPage;

    const/4 v0, 0x0

    invoke-static {p1, v0, v2}, Lcn/mhook/fragment/page/CloudRegisterPage;->-$$Nest$mhintCode(Lcn/mhook/fragment/page/CloudRegisterPage;Ljava/lang/String;I)V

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
