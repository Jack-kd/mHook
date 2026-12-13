.class Lcn/mhook/activity/editcfg/EditHookActivity$6$1;
.super Ljava/lang/Object;
.source "EditHookActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/editcfg/EditHookActivity$6;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/activity/editcfg/EditHookActivity$6;

.field final synthetic val$input:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lcn/mhook/activity/editcfg/EditHookActivity$6;Landroid/widget/EditText;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 138
    iput-object p1, p0, Lcn/mhook/activity/editcfg/EditHookActivity$6$1;->this$1:Lcn/mhook/activity/editcfg/EditHookActivity$6;

    iput-object p2, p0, Lcn/mhook/activity/editcfg/EditHookActivity$6$1;->val$input:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 141
    iget-object p1, p0, Lcn/mhook/activity/editcfg/EditHookActivity$6$1;->val$input:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    .line 142
    iget-object p2, p0, Lcn/mhook/activity/editcfg/EditHookActivity$6$1;->this$1:Lcn/mhook/activity/editcfg/EditHookActivity$6;

    iget-object p2, p2, Lcn/mhook/activity/editcfg/EditHookActivity$6;->val$detailValue:Landroid/widget/TextView;

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 143
    iget-object p2, p0, Lcn/mhook/activity/editcfg/EditHookActivity$6$1;->this$1:Lcn/mhook/activity/editcfg/EditHookActivity$6;

    iget-object p2, p2, Lcn/mhook/activity/editcfg/EditHookActivity$6;->this$0:Lcn/mhook/activity/editcfg/EditHookActivity;

    iget-object p2, p2, Lcn/mhook/activity/editcfg/EditHookActivity;->config:Lcom/alibaba/fastjson/JSONObject;

    const-string v0, "detail"

    invoke-virtual {p2, v0, p1}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
