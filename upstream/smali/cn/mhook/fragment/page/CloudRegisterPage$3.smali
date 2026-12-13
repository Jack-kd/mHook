.class Lcn/mhook/fragment/page/CloudRegisterPage$3;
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

    .line 104
    iput-object p1, p0, Lcn/mhook/fragment/page/CloudRegisterPage$3;->this$0:Lcn/mhook/fragment/page/CloudRegisterPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 1

    .line 115
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudRegisterPage$3;->this$0:Lcn/mhook/fragment/page/CloudRegisterPage;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcn/mhook/fragment/page/CloudRegisterPage;->-$$Nest$mapplyPwStrength(Lcn/mhook/fragment/page/CloudRegisterPage;Ljava/lang/String;)V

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
