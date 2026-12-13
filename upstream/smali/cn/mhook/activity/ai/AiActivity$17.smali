.class Lcn/mhook/activity/ai/AiActivity$17;
.super Ljava/lang/Object;
.source "AiActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/ai/AiActivity;->showSettings()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/ai/AiActivity;

.field final synthetic val$apiKey:Landroid/widget/EditText;

.field final synthetic val$baseUrl:Landroid/widget/EditText;

.field final synthetic val$maxSteps:Landroid/widget/EditText;

.field final synthetic val$maxTokens:Landroid/widget/EditText;

.field final synthetic val$model:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lcn/mhook/activity/ai/AiActivity;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 688
    iput-object p1, p0, Lcn/mhook/activity/ai/AiActivity$17;->this$0:Lcn/mhook/activity/ai/AiActivity;

    iput-object p2, p0, Lcn/mhook/activity/ai/AiActivity$17;->val$baseUrl:Landroid/widget/EditText;

    iput-object p3, p0, Lcn/mhook/activity/ai/AiActivity$17;->val$apiKey:Landroid/widget/EditText;

    iput-object p4, p0, Lcn/mhook/activity/ai/AiActivity$17;->val$model:Landroid/widget/EditText;

    iput-object p5, p0, Lcn/mhook/activity/ai/AiActivity$17;->val$maxTokens:Landroid/widget/EditText;

    iput-object p6, p0, Lcn/mhook/activity/ai/AiActivity$17;->val$maxSteps:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 6

    .line 691
    iget-object v0, p0, Lcn/mhook/activity/ai/AiActivity$17;->this$0:Lcn/mhook/activity/ai/AiActivity;

    iget-object v1, p0, Lcn/mhook/activity/ai/AiActivity$17;->val$baseUrl:Landroid/widget/EditText;

    iget-object v2, p0, Lcn/mhook/activity/ai/AiActivity$17;->val$apiKey:Landroid/widget/EditText;

    iget-object v3, p0, Lcn/mhook/activity/ai/AiActivity$17;->val$model:Landroid/widget/EditText;

    iget-object v4, p0, Lcn/mhook/activity/ai/AiActivity$17;->val$maxTokens:Landroid/widget/EditText;

    iget-object v5, p0, Lcn/mhook/activity/ai/AiActivity$17;->val$maxSteps:Landroid/widget/EditText;

    invoke-static/range {v0 .. v5}, Lcn/mhook/activity/ai/AiActivity;->-$$Nest$msaveSettings(Lcn/mhook/activity/ai/AiActivity;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;)V

    .line 692
    iget-object p1, p0, Lcn/mhook/activity/ai/AiActivity$17;->this$0:Lcn/mhook/activity/ai/AiActivity;

    const-string/jumbo p2, "\u5df2\u4fdd\u5b58"

    invoke-static {p1, p2}, Lcn/mhook/widget/GlassToast;->success(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
