.class Lcn/mhook/activity/ai/McpSettingActivity$15;
.super Ljava/lang/Object;
.source "McpSettingActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/ai/McpSettingActivity;->showInput(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcn/mhook/activity/ai/McpSettingActivity$InputCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/ai/McpSettingActivity;

.field final synthetic val$cb:Lcn/mhook/activity/ai/McpSettingActivity$InputCallback;

.field final synthetic val$et:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lcn/mhook/activity/ai/McpSettingActivity;Lcn/mhook/activity/ai/McpSettingActivity$InputCallback;Landroid/widget/EditText;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 373
    iput-object p1, p0, Lcn/mhook/activity/ai/McpSettingActivity$15;->this$0:Lcn/mhook/activity/ai/McpSettingActivity;

    iput-object p2, p0, Lcn/mhook/activity/ai/McpSettingActivity$15;->val$cb:Lcn/mhook/activity/ai/McpSettingActivity$InputCallback;

    iput-object p3, p0, Lcn/mhook/activity/ai/McpSettingActivity$15;->val$et:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 376
    iget-object p1, p0, Lcn/mhook/activity/ai/McpSettingActivity$15;->val$cb:Lcn/mhook/activity/ai/McpSettingActivity$InputCallback;

    iget-object p2, p0, Lcn/mhook/activity/ai/McpSettingActivity$15;->val$et:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    if-nez p2, :cond_0

    const-string p2, ""

    goto :goto_0

    :cond_0
    iget-object p2, p0, Lcn/mhook/activity/ai/McpSettingActivity$15;->val$et:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    :goto_0
    invoke-interface {p1, p2}, Lcn/mhook/activity/ai/McpSettingActivity$InputCallback;->onResult(Ljava/lang/String;)V

    return-void
.end method
