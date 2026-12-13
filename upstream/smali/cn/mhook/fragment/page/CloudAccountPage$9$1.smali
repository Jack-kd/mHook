.class Lcn/mhook/fragment/page/CloudAccountPage$9$1;
.super Ljava/lang/Object;
.source "CloudAccountPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/CloudAccountPage$9;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/fragment/page/CloudAccountPage$9;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/CloudAccountPage$9;)V
    .locals 0

    .line 289
    iput-object p1, p0, Lcn/mhook/fragment/page/CloudAccountPage$9$1;->this$1:Lcn/mhook/fragment/page/CloudAccountPage$9;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 292
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage$9$1;->this$1:Lcn/mhook/fragment/page/CloudAccountPage$9;

    iget-object v0, v0, Lcn/mhook/fragment/page/CloudAccountPage$9;->this$0:Lcn/mhook/fragment/page/CloudAccountPage;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcn/mhook/fragment/page/CloudAccountPage;->-$$Nest$msetBusy(Lcn/mhook/fragment/page/CloudAccountPage;ZLjava/lang/String;)V

    .line 293
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage$9$1;->this$1:Lcn/mhook/fragment/page/CloudAccountPage$9;

    iget-object v0, v0, Lcn/mhook/fragment/page/CloudAccountPage$9;->this$0:Lcn/mhook/fragment/page/CloudAccountPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/CloudAccountPage;->-$$Nest$fgetetPwd(Lcn/mhook/fragment/page/CloudAccountPage;)Landroid/widget/EditText;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 294
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage$9$1;->this$1:Lcn/mhook/fragment/page/CloudAccountPage$9;

    iget-object v0, v0, Lcn/mhook/fragment/page/CloudAccountPage$9;->this$0:Lcn/mhook/fragment/page/CloudAccountPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/CloudAccountPage;->-$$Nest$mrender(Lcn/mhook/fragment/page/CloudAccountPage;)V

    .line 295
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage$9$1;->this$1:Lcn/mhook/fragment/page/CloudAccountPage$9;

    iget-object v0, v0, Lcn/mhook/fragment/page/CloudAccountPage$9;->this$0:Lcn/mhook/fragment/page/CloudAccountPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/CloudAccountPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/CloudAccountPage;)Landroid/app/Activity;

    move-result-object v0

    const-string/jumbo v1, "\u767b\u5f55\u6210\u529f"

    invoke-static {v0, v1}, Lcn/mhook/widget/GlassToast;->success(Landroid/content/Context;Ljava/lang/String;)V

    .line 297
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage$9$1;->this$1:Lcn/mhook/fragment/page/CloudAccountPage$9;

    iget-object v0, v0, Lcn/mhook/fragment/page/CloudAccountPage$9;->this$0:Lcn/mhook/fragment/page/CloudAccountPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/CloudAccountPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/CloudAccountPage;)Landroid/app/Activity;

    move-result-object v0

    invoke-static {v0}, Lcn/mhook/cloud/FeatureGate;->markStale(Landroid/content/Context;)V

    .line 298
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage$9$1;->this$1:Lcn/mhook/fragment/page/CloudAccountPage$9;

    iget-object v0, v0, Lcn/mhook/fragment/page/CloudAccountPage$9;->this$0:Lcn/mhook/fragment/page/CloudAccountPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/CloudAccountPage;->-$$Nest$mrefreshMe(Lcn/mhook/fragment/page/CloudAccountPage;)V

    return-void
.end method
