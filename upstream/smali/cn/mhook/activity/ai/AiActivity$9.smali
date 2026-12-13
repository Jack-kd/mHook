.class Lcn/mhook/activity/ai/AiActivity$9;
.super Ljava/lang/Object;
.source "AiActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/ai/AiActivity;->initButtons()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/ai/AiActivity;


# direct methods
.method constructor <init>(Lcn/mhook/activity/ai/AiActivity;)V
    .locals 0

    .line 113
    iput-object p1, p0, Lcn/mhook/activity/ai/AiActivity$9;->this$0:Lcn/mhook/activity/ai/AiActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 116
    iget-object p1, p0, Lcn/mhook/activity/ai/AiActivity$9;->this$0:Lcn/mhook/activity/ai/AiActivity;

    invoke-static {p1}, Lcn/mhook/activity/ai/AiActivity;->-$$Nest$fgetaiOutput(Lcn/mhook/activity/ai/AiActivity;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/tamsiree/rxkit/RxClipboardTool;->copyText(Landroid/content/Context;Ljava/lang/CharSequence;)V

    .line 117
    iget-object p1, p0, Lcn/mhook/activity/ai/AiActivity$9;->this$0:Lcn/mhook/activity/ai/AiActivity;

    const-string/jumbo v0, "\u5df2\u590d\u5236 AI \u8f93\u51fa"

    invoke-static {p1, v0}, Lcn/mhook/widget/GlassToast;->success(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
