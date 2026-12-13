.class Lcn/mhook/activity/editcfg/EditHookActivity$6;
.super Ljava/lang/Object;
.source "EditHookActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/editcfg/EditHookActivity;->initForm()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/editcfg/EditHookActivity;

.field final synthetic val$detailValue:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcn/mhook/activity/editcfg/EditHookActivity;Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 124
    iput-object p1, p0, Lcn/mhook/activity/editcfg/EditHookActivity$6;->this$0:Lcn/mhook/activity/editcfg/EditHookActivity;

    iput-object p2, p0, Lcn/mhook/activity/editcfg/EditHookActivity$6;->val$detailValue:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 127
    new-instance p1, Landroid/widget/EditText;

    iget-object v0, p0, Lcn/mhook/activity/editcfg/EditHookActivity$6;->this$0:Lcn/mhook/activity/editcfg/EditHookActivity;

    invoke-direct {p1, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 128
    iget-object v0, p0, Lcn/mhook/activity/editcfg/EditHookActivity$6;->val$detailValue:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 129
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    const-string/jumbo v1, "\u70b9\u51fb\u586b\u5199\u5907\u6ce8"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 130
    :cond_0
    const-string v0, ""

    .line 132
    :cond_1
    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    const/4 v0, 0x1

    .line 133
    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setInputType(I)V

    .line 134
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcn/mhook/activity/editcfg/EditHookActivity$6;->this$0:Lcn/mhook/activity/editcfg/EditHookActivity;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string/jumbo v1, "\u5907\u6ce8"

    .line 135
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 136
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string/jumbo v1, "\u53d6\u6d88"

    const/4 v2, 0x0

    .line 137
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcn/mhook/activity/editcfg/EditHookActivity$6$1;

    invoke-direct {v1, p0, p1}, Lcn/mhook/activity/editcfg/EditHookActivity$6$1;-><init>(Lcn/mhook/activity/editcfg/EditHookActivity$6;Landroid/widget/EditText;)V

    .line 138
    const-string/jumbo p1, "\u786e\u5b9a"

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 146
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method
