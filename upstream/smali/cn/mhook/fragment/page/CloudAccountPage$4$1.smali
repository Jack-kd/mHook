.class Lcn/mhook/fragment/page/CloudAccountPage$4$1;
.super Ljava/lang/Object;
.source "CloudAccountPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/CloudAccountPage$4;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/fragment/page/CloudAccountPage$4;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/CloudAccountPage$4;)V
    .locals 0

    .line 107
    iput-object p1, p0, Lcn/mhook/fragment/page/CloudAccountPage$4$1;->this$1:Lcn/mhook/fragment/page/CloudAccountPage$4;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 110
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage$4$1;->this$1:Lcn/mhook/fragment/page/CloudAccountPage$4;

    iget-object v0, v0, Lcn/mhook/fragment/page/CloudAccountPage$4;->this$0:Lcn/mhook/fragment/page/CloudAccountPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/CloudAccountPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/CloudAccountPage;)Landroid/app/Activity;

    move-result-object v0

    invoke-static {v0}, Lcn/mhook/cloud/CloudApi;->logout(Landroid/content/Context;)V

    .line 111
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage$4$1;->this$1:Lcn/mhook/fragment/page/CloudAccountPage$4;

    iget-object v0, v0, Lcn/mhook/fragment/page/CloudAccountPage$4;->this$0:Lcn/mhook/fragment/page/CloudAccountPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/CloudAccountPage;->-$$Nest$fgetui(Lcn/mhook/fragment/page/CloudAccountPage;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcn/mhook/fragment/page/CloudAccountPage$4$1$1;

    invoke-direct {v1, p0}, Lcn/mhook/fragment/page/CloudAccountPage$4$1$1;-><init>(Lcn/mhook/fragment/page/CloudAccountPage$4$1;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
