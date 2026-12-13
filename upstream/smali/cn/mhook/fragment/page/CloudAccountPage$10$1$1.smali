.class Lcn/mhook/fragment/page/CloudAccountPage$10$1$1;
.super Ljava/lang/Object;
.source "CloudAccountPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/CloudAccountPage$10$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcn/mhook/fragment/page/CloudAccountPage$10$1;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/CloudAccountPage$10$1;)V
    .locals 0

    .line 355
    iput-object p1, p0, Lcn/mhook/fragment/page/CloudAccountPage$10$1$1;->this$2:Lcn/mhook/fragment/page/CloudAccountPage$10$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 358
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage$10$1$1;->this$2:Lcn/mhook/fragment/page/CloudAccountPage$10$1;

    iget-object v0, v0, Lcn/mhook/fragment/page/CloudAccountPage$10$1;->this$1:Lcn/mhook/fragment/page/CloudAccountPage$10;

    iget-object v0, v0, Lcn/mhook/fragment/page/CloudAccountPage$10;->val$dlg:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    .line 359
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage$10$1$1;->this$2:Lcn/mhook/fragment/page/CloudAccountPage$10$1;

    iget-object v0, v0, Lcn/mhook/fragment/page/CloudAccountPage$10$1;->this$1:Lcn/mhook/fragment/page/CloudAccountPage$10;

    iget-object v0, v0, Lcn/mhook/fragment/page/CloudAccountPage$10;->this$0:Lcn/mhook/fragment/page/CloudAccountPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/CloudAccountPage;->-$$Nest$mrender(Lcn/mhook/fragment/page/CloudAccountPage;)V

    .line 360
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage$10$1$1;->this$2:Lcn/mhook/fragment/page/CloudAccountPage$10$1;

    iget-object v0, v0, Lcn/mhook/fragment/page/CloudAccountPage$10$1;->this$1:Lcn/mhook/fragment/page/CloudAccountPage$10;

    iget-object v0, v0, Lcn/mhook/fragment/page/CloudAccountPage$10;->this$0:Lcn/mhook/fragment/page/CloudAccountPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/CloudAccountPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/CloudAccountPage;)Landroid/app/Activity;

    move-result-object v0

    const-string/jumbo v1, "\u5bc6\u7801\u5df2\u4fee\u6539\uff0c\u8bf7\u91cd\u65b0\u767b\u5f55"

    invoke-static {v0, v1}, Lcn/mhook/widget/GlassToast;->success(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
