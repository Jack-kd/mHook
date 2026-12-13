.class Lcn/mhook/fragment/page/CloudRegisterPage$7$1;
.super Ljava/lang/Object;
.source "CloudRegisterPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/CloudRegisterPage$7;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/fragment/page/CloudRegisterPage$7;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/CloudRegisterPage$7;)V
    .locals 0

    .line 260
    iput-object p1, p0, Lcn/mhook/fragment/page/CloudRegisterPage$7$1;->this$1:Lcn/mhook/fragment/page/CloudRegisterPage$7;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 263
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudRegisterPage$7$1;->this$1:Lcn/mhook/fragment/page/CloudRegisterPage$7;

    iget-object v0, v0, Lcn/mhook/fragment/page/CloudRegisterPage$7;->this$0:Lcn/mhook/fragment/page/CloudRegisterPage;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcn/mhook/fragment/page/CloudRegisterPage;->-$$Nest$msetBusy(Lcn/mhook/fragment/page/CloudRegisterPage;Z)V

    .line 264
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudRegisterPage$7$1;->this$1:Lcn/mhook/fragment/page/CloudRegisterPage$7;

    iget-object v0, v0, Lcn/mhook/fragment/page/CloudRegisterPage$7;->this$0:Lcn/mhook/fragment/page/CloudRegisterPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/CloudRegisterPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/CloudRegisterPage;)Landroid/app/Activity;

    move-result-object v0

    const-string/jumbo v1, "\u6ce8\u518c\u6210\u529f\uff0c\u5df2\u81ea\u52a8\u767b\u5f55"

    invoke-static {v0, v1}, Lcn/mhook/widget/GlassToast;->success(Landroid/content/Context;Ljava/lang/String;)V

    .line 265
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudRegisterPage$7$1;->this$1:Lcn/mhook/fragment/page/CloudRegisterPage$7;

    iget-object v0, v0, Lcn/mhook/fragment/page/CloudRegisterPage$7;->this$0:Lcn/mhook/fragment/page/CloudRegisterPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/CloudRegisterPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/CloudRegisterPage;)Landroid/app/Activity;

    move-result-object v0

    instance-of v0, v0, Lcn/mhook/activity/MainActivity;

    if-eqz v0, :cond_0

    .line 266
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudRegisterPage$7$1;->this$1:Lcn/mhook/fragment/page/CloudRegisterPage$7;

    iget-object v0, v0, Lcn/mhook/fragment/page/CloudRegisterPage$7;->this$0:Lcn/mhook/fragment/page/CloudRegisterPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/CloudRegisterPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/CloudRegisterPage;)Landroid/app/Activity;

    move-result-object v0

    check-cast v0, Lcn/mhook/activity/MainActivity;

    const/16 v1, 0x1b

    .line 267
    invoke-virtual {v0, v1}, Lcn/mhook/activity/MainActivity;->openInlinePage(I)V

    :cond_0
    return-void
.end method
