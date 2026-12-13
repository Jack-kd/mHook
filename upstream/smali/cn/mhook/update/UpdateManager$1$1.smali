.class Lcn/mhook/update/UpdateManager$1$1;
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

.field final synthetic val$t:Ljava/lang/Throwable;


# direct methods
.method constructor <init>(Lcn/mhook/update/UpdateManager$1;Ljava/lang/Throwable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 71
    iput-object p1, p0, Lcn/mhook/update/UpdateManager$1$1;->this$0:Lcn/mhook/update/UpdateManager$1;

    iput-object p2, p0, Lcn/mhook/update/UpdateManager$1$1;->val$t:Ljava/lang/Throwable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 74
    iget-object v0, p0, Lcn/mhook/update/UpdateManager$1$1;->this$0:Lcn/mhook/update/UpdateManager$1;

    iget-boolean v0, v0, Lcn/mhook/update/UpdateManager$1;->val$manual:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcn/mhook/update/UpdateManager$1$1;->this$0:Lcn/mhook/update/UpdateManager$1;

    iget-object v0, v0, Lcn/mhook/update/UpdateManager$1;->val$activity:Landroid/app/Activity;

    iget-object v1, p0, Lcn/mhook/update/UpdateManager$1$1;->val$t:Ljava/lang/Throwable;

    invoke-static {v0, v1}, Lcn/mhook/update/UpdateManager;->-$$Nest$smshowError(Landroid/app/Activity;Ljava/lang/Throwable;)V

    :cond_0
    return-void
.end method
