.class Lcn/mhook/activity/ai/AiActivity$10$1;
.super Ljava/lang/Object;
.source "AiActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/ai/AiActivity$10;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/activity/ai/AiActivity$10;

.field final synthetic val$name:Ljava/lang/String;

.field final synthetic val$pkg:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcn/mhook/activity/ai/AiActivity$10;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 169
    iput-object p1, p0, Lcn/mhook/activity/ai/AiActivity$10$1;->this$1:Lcn/mhook/activity/ai/AiActivity$10;

    iput-object p2, p0, Lcn/mhook/activity/ai/AiActivity$10$1;->val$pkg:Ljava/lang/String;

    iput-object p3, p0, Lcn/mhook/activity/ai/AiActivity$10$1;->val$name:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 172
    iget-object v0, p0, Lcn/mhook/activity/ai/AiActivity$10$1;->val$pkg:Ljava/lang/String;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 176
    :cond_0
    iget-object v0, p0, Lcn/mhook/activity/ai/AiActivity$10$1;->this$1:Lcn/mhook/activity/ai/AiActivity$10;

    iget-object v0, v0, Lcn/mhook/activity/ai/AiActivity$10;->this$0:Lcn/mhook/activity/ai/AiActivity;

    iget-object v1, p0, Lcn/mhook/activity/ai/AiActivity$10$1;->val$pkg:Ljava/lang/String;

    invoke-static {v0, v1}, Lcn/mhook/activity/ai/AiActivity;->-$$Nest$fputappPkg(Lcn/mhook/activity/ai/AiActivity;Ljava/lang/String;)V

    .line 177
    iget-object v0, p0, Lcn/mhook/activity/ai/AiActivity$10$1;->this$1:Lcn/mhook/activity/ai/AiActivity$10;

    iget-object v0, v0, Lcn/mhook/activity/ai/AiActivity$10;->this$0:Lcn/mhook/activity/ai/AiActivity;

    iget-object v1, p0, Lcn/mhook/activity/ai/AiActivity$10$1;->val$name:Ljava/lang/String;

    invoke-static {v0, v1}, Lcn/mhook/activity/ai/AiActivity;->-$$Nest$fputappName(Lcn/mhook/activity/ai/AiActivity;Ljava/lang/String;)V

    .line 178
    iget-object v0, p0, Lcn/mhook/activity/ai/AiActivity$10$1;->this$1:Lcn/mhook/activity/ai/AiActivity$10;

    iget-object v0, v0, Lcn/mhook/activity/ai/AiActivity$10;->this$0:Lcn/mhook/activity/ai/AiActivity;

    invoke-static {v0}, Lcn/mhook/activity/ai/AiActivity;->-$$Nest$fgetaiAppName(Lcn/mhook/activity/ai/AiActivity;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcn/mhook/activity/ai/AiActivity$10$1;->this$1:Lcn/mhook/activity/ai/AiActivity$10;

    iget-object v2, v2, Lcn/mhook/activity/ai/AiActivity$10;->this$0:Lcn/mhook/activity/ai/AiActivity;

    invoke-static {v2}, Lcn/mhook/activity/ai/AiActivity;->-$$Nest$fgetappName(Lcn/mhook/activity/ai/AiActivity;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcn/mhook/activity/ai/AiActivity$10$1;->val$pkg:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n\u63d0\u793a\uff1a\u8bf7\u5c06\u9700\u5206\u6790\u5e94\u7528\u590d\u5236\u5230\u60a8\u6240\u7528\u7684 MCP \u670d\u52a1\u5668\u6307\u5b9a\u76ee\u5f55"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 180
    iget-object v0, p0, Lcn/mhook/activity/ai/AiActivity$10$1;->this$1:Lcn/mhook/activity/ai/AiActivity$10;

    iget-object v0, v0, Lcn/mhook/activity/ai/AiActivity$10;->this$0:Lcn/mhook/activity/ai/AiActivity;

    invoke-static {v0}, Lcn/mhook/activity/ai/AiActivity;->-$$Nest$fgetaiAppName(Lcn/mhook/activity/ai/AiActivity;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcn/mhook/activity/ai/AiActivity$10$1;->this$1:Lcn/mhook/activity/ai/AiActivity$10;

    iget-object v1, v1, Lcn/mhook/activity/ai/AiActivity$10;->this$0:Lcn/mhook/activity/ai/AiActivity;

    invoke-virtual {v1}, Lcn/mhook/activity/ai/AiActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcn/mhook/mhook/R$color;->md_primary:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    return-void

    .line 173
    :cond_1
    :goto_0
    iget-object v0, p0, Lcn/mhook/activity/ai/AiActivity$10$1;->this$1:Lcn/mhook/activity/ai/AiActivity$10;

    iget-object v0, v0, Lcn/mhook/activity/ai/AiActivity$10;->this$0:Lcn/mhook/activity/ai/AiActivity;

    const-string/jumbo v1, "\u65e0\u6cd5\u89e3\u6790\u8be5 APK \u7684\u5305\u540d"

    invoke-static {v0, v1}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
