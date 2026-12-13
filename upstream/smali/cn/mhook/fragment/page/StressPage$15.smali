.class Lcn/mhook/fragment/page/StressPage$15;
.super Ljava/lang/Object;
.source "StressPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/StressPage;->doCancel(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/fragment/page/StressPage;

.field final synthetic val$id:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/StressPage;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 778
    iput-object p1, p0, Lcn/mhook/fragment/page/StressPage$15;->this$0:Lcn/mhook/fragment/page/StressPage;

    iput-object p2, p0, Lcn/mhook/fragment/page/StressPage$15;->val$id:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 783
    :try_start_0
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage$15;->this$0:Lcn/mhook/fragment/page/StressPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/StressPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/StressPage;)Landroid/app/Activity;

    move-result-object v0

    iget-object v1, p0, Lcn/mhook/fragment/page/StressPage$15;->val$id:Ljava/lang/String;

    invoke-static {v0, v1}, Lcn/mhook/cloud/CloudApi;->stressCancel(Landroid/content/Context;Ljava/lang/String;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v0, 0x0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 785
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    .line 788
    :goto_0
    iget-object v1, p0, Lcn/mhook/fragment/page/StressPage$15;->this$0:Lcn/mhook/fragment/page/StressPage;

    invoke-static {v1}, Lcn/mhook/fragment/page/StressPage;->-$$Nest$fgetui(Lcn/mhook/fragment/page/StressPage;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcn/mhook/fragment/page/StressPage$15$1;

    invoke-direct {v2, p0, v0}, Lcn/mhook/fragment/page/StressPage$15$1;-><init>(Lcn/mhook/fragment/page/StressPage$15;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
