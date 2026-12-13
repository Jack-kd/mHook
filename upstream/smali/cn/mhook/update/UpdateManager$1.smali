.class Lcn/mhook/update/UpdateManager$1;
.super Ljava/lang/Object;
.source "UpdateManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/update/UpdateManager;->checkAndShow(Landroid/app/Activity;ZLjava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$manual:Z

.field final synthetic val$onDone:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Landroid/app/Activity;ZLjava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 64
    iput-object p1, p0, Lcn/mhook/update/UpdateManager$1;->val$activity:Landroid/app/Activity;

    iput-boolean p2, p0, Lcn/mhook/update/UpdateManager$1;->val$manual:Z

    iput-object p3, p0, Lcn/mhook/update/UpdateManager$1;->val$onDone:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 69
    :try_start_0
    invoke-static {}, Lcn/mhook/update/UpdateChecker;->fetchLatest()Lcn/mhook/update/UpdateChecker$ReleaseInfo;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 80
    iget-object v1, p0, Lcn/mhook/update/UpdateManager$1;->val$activity:Landroid/app/Activity;

    new-instance v2, Lcn/mhook/update/UpdateManager$1$2;

    invoke-direct {v2, p0, v0}, Lcn/mhook/update/UpdateManager$1$2;-><init>(Lcn/mhook/update/UpdateManager$1;Lcn/mhook/update/UpdateChecker$ReleaseInfo;)V

    invoke-virtual {v1, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    :catchall_0
    move-exception v0

    .line 71
    iget-object v1, p0, Lcn/mhook/update/UpdateManager$1;->val$activity:Landroid/app/Activity;

    new-instance v2, Lcn/mhook/update/UpdateManager$1$1;

    invoke-direct {v2, p0, v0}, Lcn/mhook/update/UpdateManager$1$1;-><init>(Lcn/mhook/update/UpdateManager$1;Ljava/lang/Throwable;)V

    invoke-virtual {v1, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 77
    iget-object v0, p0, Lcn/mhook/update/UpdateManager$1;->val$activity:Landroid/app/Activity;

    iget-object v1, p0, Lcn/mhook/update/UpdateManager$1;->val$onDone:Ljava/lang/Runnable;

    invoke-static {v0, v1}, Lcn/mhook/update/UpdateManager;->-$$Nest$smfireDone(Landroid/app/Activity;Ljava/lang/Runnable;)V

    return-void
.end method
