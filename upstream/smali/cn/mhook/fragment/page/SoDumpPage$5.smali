.class Lcn/mhook/fragment/page/SoDumpPage$5;
.super Ljava/lang/Object;
.source "SoDumpPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/SoDumpPage;->start()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/fragment/page/SoDumpPage;

.field final synthetic val$cfg:Lcn/mhook/sodump/SoDumpRunner$Config;


# direct methods
.method static bridge synthetic -$$Nest$mfinish(Lcn/mhook/fragment/page/SoDumpPage$5;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/fragment/page/SoDumpPage$5;->finish()V

    return-void
.end method

.method constructor <init>(Lcn/mhook/fragment/page/SoDumpPage;Lcn/mhook/sodump/SoDumpRunner$Config;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 179
    iput-object p1, p0, Lcn/mhook/fragment/page/SoDumpPage$5;->this$0:Lcn/mhook/fragment/page/SoDumpPage;

    iput-object p2, p0, Lcn/mhook/fragment/page/SoDumpPage$5;->val$cfg:Lcn/mhook/sodump/SoDumpRunner$Config;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private finish()V
    .locals 2

    .line 210
    iget-object v0, p0, Lcn/mhook/fragment/page/SoDumpPage$5;->this$0:Lcn/mhook/fragment/page/SoDumpPage;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcn/mhook/fragment/page/SoDumpPage;->-$$Nest$fputrunning(Lcn/mhook/fragment/page/SoDumpPage;Z)V

    .line 211
    iget-object v0, p0, Lcn/mhook/fragment/page/SoDumpPage$5;->this$0:Lcn/mhook/fragment/page/SoDumpPage;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcn/mhook/fragment/page/SoDumpPage;->-$$Nest$msetButtonsEnabled(Lcn/mhook/fragment/page/SoDumpPage;Z)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 183
    :try_start_0
    iget-object v0, p0, Lcn/mhook/fragment/page/SoDumpPage$5;->val$cfg:Lcn/mhook/sodump/SoDumpRunner$Config;

    invoke-static {v0}, Lcn/mhook/sodump/SoDumpRunner;->run(Lcn/mhook/sodump/SoDumpRunner$Config;)Lcn/mhook/sodump/SoDumpRunner$Outcome;

    move-result-object v0

    .line 184
    iget-object v1, p0, Lcn/mhook/fragment/page/SoDumpPage$5;->this$0:Lcn/mhook/fragment/page/SoDumpPage;

    invoke-static {v1}, Lcn/mhook/fragment/page/SoDumpPage;->-$$Nest$fgetui(Lcn/mhook/fragment/page/SoDumpPage;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcn/mhook/fragment/page/SoDumpPage$5$1;

    invoke-direct {v2, p0, v0}, Lcn/mhook/fragment/page/SoDumpPage$5$1;-><init>(Lcn/mhook/fragment/page/SoDumpPage$5;Lcn/mhook/sodump/SoDumpRunner$Outcome;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 205
    invoke-static {}, Lcn/mhook/sodump/SoDumpHook;->clear()V

    return-void

    :catchall_0
    move-exception v0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 195
    :try_start_1
    iget-object v1, p0, Lcn/mhook/fragment/page/SoDumpPage$5;->this$0:Lcn/mhook/fragment/page/SoDumpPage;

    invoke-static {v1}, Lcn/mhook/fragment/page/SoDumpPage;->-$$Nest$fgetui(Lcn/mhook/fragment/page/SoDumpPage;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcn/mhook/fragment/page/SoDumpPage$5$2;

    invoke-direct {v2, p0, v0}, Lcn/mhook/fragment/page/SoDumpPage$5$2;-><init>(Lcn/mhook/fragment/page/SoDumpPage$5;Ljava/lang/Exception;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 205
    invoke-static {}, Lcn/mhook/sodump/SoDumpHook;->clear()V

    return-void

    :goto_0
    invoke-static {}, Lcn/mhook/sodump/SoDumpHook;->clear()V

    .line 206
    throw v0
.end method
