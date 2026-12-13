.class Lcn/mhook/fragment/page/CloudAccountPage$4$1$1;
.super Ljava/lang/Object;
.source "CloudAccountPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/CloudAccountPage$4$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcn/mhook/fragment/page/CloudAccountPage$4$1;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/CloudAccountPage$4$1;)V
    .locals 0

    .line 111
    iput-object p1, p0, Lcn/mhook/fragment/page/CloudAccountPage$4$1$1;->this$2:Lcn/mhook/fragment/page/CloudAccountPage$4$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 115
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage$4$1$1;->this$2:Lcn/mhook/fragment/page/CloudAccountPage$4$1;

    iget-object v0, v0, Lcn/mhook/fragment/page/CloudAccountPage$4$1;->this$1:Lcn/mhook/fragment/page/CloudAccountPage$4;

    iget-object v0, v0, Lcn/mhook/fragment/page/CloudAccountPage$4;->this$0:Lcn/mhook/fragment/page/CloudAccountPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/CloudAccountPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/CloudAccountPage;)Landroid/app/Activity;

    move-result-object v0

    invoke-static {v0}, Lcn/mhook/cloud/FeatureGate;->invalidate(Landroid/content/Context;)V

    .line 116
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage$4$1$1;->this$2:Lcn/mhook/fragment/page/CloudAccountPage$4$1;

    iget-object v0, v0, Lcn/mhook/fragment/page/CloudAccountPage$4$1;->this$1:Lcn/mhook/fragment/page/CloudAccountPage$4;

    iget-object v0, v0, Lcn/mhook/fragment/page/CloudAccountPage$4;->this$0:Lcn/mhook/fragment/page/CloudAccountPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/CloudAccountPage;->-$$Nest$mrender(Lcn/mhook/fragment/page/CloudAccountPage;)V

    return-void
.end method
