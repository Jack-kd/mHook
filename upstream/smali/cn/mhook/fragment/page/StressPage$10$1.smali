.class Lcn/mhook/fragment/page/StressPage$10$1;
.super Ljava/lang/Object;
.source "StressPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/StressPage$10;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/fragment/page/StressPage$10;

.field final synthetic val$dR:Lcom/alibaba/fastjson/JSONObject;

.field final synthetic val$errR:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/StressPage$10;Lcom/alibaba/fastjson/JSONObject;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 580
    iput-object p1, p0, Lcn/mhook/fragment/page/StressPage$10$1;->this$1:Lcn/mhook/fragment/page/StressPage$10;

    iput-object p2, p0, Lcn/mhook/fragment/page/StressPage$10$1;->val$dR:Lcom/alibaba/fastjson/JSONObject;

    iput-object p3, p0, Lcn/mhook/fragment/page/StressPage$10$1;->val$errR:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 583
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage$10$1;->this$1:Lcn/mhook/fragment/page/StressPage$10;

    iget-object v0, v0, Lcn/mhook/fragment/page/StressPage$10;->this$0:Lcn/mhook/fragment/page/StressPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/StressPage;->-$$Nest$fgetalive(Lcn/mhook/fragment/page/StressPage;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 586
    :cond_0
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage$10$1;->this$1:Lcn/mhook/fragment/page/StressPage$10;

    iget-object v0, v0, Lcn/mhook/fragment/page/StressPage$10;->this$0:Lcn/mhook/fragment/page/StressPage;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcn/mhook/fragment/page/StressPage;->-$$Nest$fputsubmitting(Lcn/mhook/fragment/page/StressPage;Z)V

    .line 587
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage$10$1;->val$dR:Lcom/alibaba/fastjson/JSONObject;

    if-eqz v0, :cond_4

    .line 588
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage$10$1;->this$1:Lcn/mhook/fragment/page/StressPage$10;

    iget-object v0, v0, Lcn/mhook/fragment/page/StressPage$10;->this$0:Lcn/mhook/fragment/page/StressPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/StressPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/StressPage;)Landroid/app/Activity;

    move-result-object v0

    const-string/jumbo v2, "\u5df2\u63d0\u4ea4\u538b\u6d4b"

    invoke-static {v0, v2}, Lcn/mhook/widget/GlassToast;->success(Landroid/content/Context;Ljava/lang/String;)V

    .line 590
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage$10$1;->this$1:Lcn/mhook/fragment/page/StressPage$10;

    iget-object v0, v0, Lcn/mhook/fragment/page/StressPage$10;->this$0:Lcn/mhook/fragment/page/StressPage;

    invoke-static {v0, v1}, Lcn/mhook/fragment/page/StressPage;->-$$Nest$fputauthorized(Lcn/mhook/fragment/page/StressPage;Z)V

    .line 591
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage$10$1;->this$1:Lcn/mhook/fragment/page/StressPage$10;

    iget-object v0, v0, Lcn/mhook/fragment/page/StressPage$10;->this$0:Lcn/mhook/fragment/page/StressPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/StressPage;->-$$Nest$mupdateSignRow(Lcn/mhook/fragment/page/StressPage;)V

    .line 592
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage$10$1;->val$dR:Lcom/alibaba/fastjson/JSONObject;

    const-string v1, "credits"

    invoke-virtual {v0, v1}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage$10$1;->this$1:Lcn/mhook/fragment/page/StressPage$10;

    iget-object v0, v0, Lcn/mhook/fragment/page/StressPage$10;->this$0:Lcn/mhook/fragment/page/StressPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/StressPage;->-$$Nest$fgettvCredits(Lcn/mhook/fragment/page/StressPage;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 593
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage$10$1;->this$1:Lcn/mhook/fragment/page/StressPage$10;

    iget-object v0, v0, Lcn/mhook/fragment/page/StressPage$10;->this$0:Lcn/mhook/fragment/page/StressPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/StressPage;->-$$Nest$fgettvCredits(Lcn/mhook/fragment/page/StressPage;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v2, p0, Lcn/mhook/fragment/page/StressPage$10$1;->val$dR:Lcom/alibaba/fastjson/JSONObject;

    invoke-virtual {v2, v1}, Lcom/alibaba/fastjson/JSONObject;->getIntValue(Ljava/lang/String;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 595
    :cond_1
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage$10$1;->this$1:Lcn/mhook/fragment/page/StressPage$10;

    iget-object v0, v0, Lcn/mhook/fragment/page/StressPage$10;->this$0:Lcn/mhook/fragment/page/StressPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/StressPage;->-$$Nest$fgetetBody(Lcn/mhook/fragment/page/StressPage;)Landroid/widget/EditText;

    move-result-object v0

    const-string v1, ""

    if-eqz v0, :cond_2

    .line 596
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage$10$1;->this$1:Lcn/mhook/fragment/page/StressPage$10;

    iget-object v0, v0, Lcn/mhook/fragment/page/StressPage$10;->this$0:Lcn/mhook/fragment/page/StressPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/StressPage;->-$$Nest$fgetetBody(Lcn/mhook/fragment/page/StressPage;)Landroid/widget/EditText;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 598
    :cond_2
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage$10$1;->this$1:Lcn/mhook/fragment/page/StressPage$10;

    iget-object v0, v0, Lcn/mhook/fragment/page/StressPage$10;->this$0:Lcn/mhook/fragment/page/StressPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/StressPage;->-$$Nest$fgetetVerify(Lcn/mhook/fragment/page/StressPage;)Landroid/widget/EditText;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 599
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage$10$1;->this$1:Lcn/mhook/fragment/page/StressPage$10;

    iget-object v0, v0, Lcn/mhook/fragment/page/StressPage$10;->this$0:Lcn/mhook/fragment/page/StressPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/StressPage;->-$$Nest$fgetetVerify(Lcn/mhook/fragment/page/StressPage;)Landroid/widget/EditText;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 601
    :cond_3
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage$10$1;->this$1:Lcn/mhook/fragment/page/StressPage$10;

    iget-object v0, v0, Lcn/mhook/fragment/page/StressPage$10;->this$0:Lcn/mhook/fragment/page/StressPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/StressPage;->-$$Nest$mloadConfig(Lcn/mhook/fragment/page/StressPage;)V

    return-void

    .line 603
    :cond_4
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage$10$1;->this$1:Lcn/mhook/fragment/page/StressPage$10;

    iget-object v0, v0, Lcn/mhook/fragment/page/StressPage$10;->this$0:Lcn/mhook/fragment/page/StressPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/StressPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/StressPage;)Landroid/app/Activity;

    move-result-object v0

    iget-object v1, p0, Lcn/mhook/fragment/page/StressPage$10$1;->this$1:Lcn/mhook/fragment/page/StressPage$10;

    iget-object v1, v1, Lcn/mhook/fragment/page/StressPage$10;->this$0:Lcn/mhook/fragment/page/StressPage;

    iget-object v2, p0, Lcn/mhook/fragment/page/StressPage$10$1;->val$errR:Ljava/lang/String;

    invoke-static {v1, v2}, Lcn/mhook/fragment/page/StressPage;->-$$Nest$merrText(Lcn/mhook/fragment/page/StressPage;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    .line 605
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage$10$1;->val$errR:Ljava/lang/String;

    if-eqz v0, :cond_6

    const-string/jumbo v1, "\u5df2\u5173\u95ed"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_5

    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage$10$1;->val$errR:Ljava/lang/String;

    const-string/jumbo v1, "\u79ef\u5206"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 606
    :cond_5
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage$10$1;->this$1:Lcn/mhook/fragment/page/StressPage$10;

    iget-object v0, v0, Lcn/mhook/fragment/page/StressPage$10;->this$0:Lcn/mhook/fragment/page/StressPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/StressPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/StressPage;)Landroid/app/Activity;

    move-result-object v0

    invoke-static {v0}, Lcn/mhook/cloud/FeatureGate;->markStale(Landroid/content/Context;)V

    .line 608
    :cond_6
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage$10$1;->this$1:Lcn/mhook/fragment/page/StressPage$10;

    iget-object v0, v0, Lcn/mhook/fragment/page/StressPage$10;->this$0:Lcn/mhook/fragment/page/StressPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/StressPage;->-$$Nest$mupdateSubmit(Lcn/mhook/fragment/page/StressPage;)V

    return-void
.end method
