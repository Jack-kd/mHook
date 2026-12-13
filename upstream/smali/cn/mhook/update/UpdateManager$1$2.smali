.class Lcn/mhook/update/UpdateManager$1$2;
.super Ljava/lang/Object;
.source "UpdateManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/update/UpdateManager$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/update/UpdateManager$1;

.field final synthetic val$info:Lcn/mhook/update/UpdateChecker$ReleaseInfo;


# direct methods
.method constructor <init>(Lcn/mhook/update/UpdateManager$1;Lcn/mhook/update/UpdateChecker$ReleaseInfo;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 80
    iput-object p1, p0, Lcn/mhook/update/UpdateManager$1$2;->this$0:Lcn/mhook/update/UpdateManager$1;

    iput-object p2, p0, Lcn/mhook/update/UpdateManager$1$2;->val$info:Lcn/mhook/update/UpdateChecker$ReleaseInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 83
    iget-object v0, p0, Lcn/mhook/update/UpdateManager$1$2;->this$0:Lcn/mhook/update/UpdateManager$1;

    iget-object v0, v0, Lcn/mhook/update/UpdateManager$1;->val$activity:Landroid/app/Activity;

    iget-object v1, p0, Lcn/mhook/update/UpdateManager$1$2;->val$info:Lcn/mhook/update/UpdateChecker$ReleaseInfo;

    iget-object v2, p0, Lcn/mhook/update/UpdateManager$1$2;->this$0:Lcn/mhook/update/UpdateManager$1;

    iget-boolean v2, v2, Lcn/mhook/update/UpdateManager$1;->val$manual:Z

    iget-object v3, p0, Lcn/mhook/update/UpdateManager$1$2;->this$0:Lcn/mhook/update/UpdateManager$1;

    iget-object v3, v3, Lcn/mhook/update/UpdateManager$1;->val$onDone:Ljava/lang/Runnable;

    invoke-static {v0, v1, v2, v3}, Lcn/mhook/update/UpdateManager;->-$$Nest$smshowResult(Landroid/app/Activity;Lcn/mhook/update/UpdateChecker$ReleaseInfo;ZLjava/lang/Runnable;)V

    return-void
.end method
