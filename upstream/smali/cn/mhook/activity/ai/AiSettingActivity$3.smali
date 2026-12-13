.class Lcn/mhook/activity/ai/AiSettingActivity$3;
.super Ljava/lang/Object;
.source "AiSettingActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/ai/AiSettingActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/ai/AiSettingActivity;


# direct methods
.method constructor <init>(Lcn/mhook/activity/ai/AiSettingActivity;)V
    .locals 0

    .line 56
    iput-object p1, p0, Lcn/mhook/activity/ai/AiSettingActivity$3;->this$0:Lcn/mhook/activity/ai/AiSettingActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 59
    iget-object p1, p0, Lcn/mhook/activity/ai/AiSettingActivity$3;->this$0:Lcn/mhook/activity/ai/AiSettingActivity;

    invoke-static {p1}, Lcn/mhook/activity/ai/AiSettingActivity;->-$$Nest$fgetkeyVisible(Lcn/mhook/activity/ai/AiSettingActivity;)Z

    move-result v0

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    invoke-static {p1, v0}, Lcn/mhook/activity/ai/AiSettingActivity;->-$$Nest$fputkeyVisible(Lcn/mhook/activity/ai/AiSettingActivity;Z)V

    .line 60
    iget-object p1, p0, Lcn/mhook/activity/ai/AiSettingActivity$3;->this$0:Lcn/mhook/activity/ai/AiSettingActivity;

    invoke-static {p1}, Lcn/mhook/activity/ai/AiSettingActivity;->-$$Nest$fgetetApiKey(Lcn/mhook/activity/ai/AiSettingActivity;)Landroid/widget/EditText;

    move-result-object p1

    iget-object v0, p0, Lcn/mhook/activity/ai/AiSettingActivity$3;->this$0:Lcn/mhook/activity/ai/AiSettingActivity;

    invoke-static {v0}, Lcn/mhook/activity/ai/AiSettingActivity;->-$$Nest$fgetkeyVisible(Lcn/mhook/activity/ai/AiSettingActivity;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/16 v1, 0x81

    :goto_0
    invoke-virtual {p1, v1}, Landroid/widget/EditText;->setInputType(I)V

    .line 63
    iget-object p1, p0, Lcn/mhook/activity/ai/AiSettingActivity$3;->this$0:Lcn/mhook/activity/ai/AiSettingActivity;

    invoke-static {p1}, Lcn/mhook/activity/ai/AiSettingActivity;->-$$Nest$fgetetApiKey(Lcn/mhook/activity/ai/AiSettingActivity;)Landroid/widget/EditText;

    move-result-object p1

    iget-object v0, p0, Lcn/mhook/activity/ai/AiSettingActivity$3;->this$0:Lcn/mhook/activity/ai/AiSettingActivity;

    invoke-static {v0}, Lcn/mhook/activity/ai/AiSettingActivity;->-$$Nest$fgetetApiKey(Lcn/mhook/activity/ai/AiSettingActivity;)Landroid/widget/EditText;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Landroid/text/Editable;->length()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setSelection(I)V

    return-void
.end method
