.class Lcn/mhook/fragment/page/RootlessDumpPage$5$1;
.super Ljava/lang/Object;
.source "RootlessDumpPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/RootlessDumpPage$5;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/fragment/page/RootlessDumpPage$5;

.field final synthetic val$exported:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/RootlessDumpPage$5;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 198
    iput-object p1, p0, Lcn/mhook/fragment/page/RootlessDumpPage$5$1;->this$1:Lcn/mhook/fragment/page/RootlessDumpPage$5;

    iput-object p2, p0, Lcn/mhook/fragment/page/RootlessDumpPage$5$1;->val$exported:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 201
    iget-object v0, p0, Lcn/mhook/fragment/page/RootlessDumpPage$5$1;->val$exported:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 202
    iget-object v0, p0, Lcn/mhook/fragment/page/RootlessDumpPage$5$1;->this$1:Lcn/mhook/fragment/page/RootlessDumpPage$5;

    iget-object v0, v0, Lcn/mhook/fragment/page/RootlessDumpPage$5;->this$0:Lcn/mhook/fragment/page/RootlessDumpPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/RootlessDumpPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/RootlessDumpPage;)Landroid/app/Activity;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u5df2\u5bfc\u51fa\uff1a"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcn/mhook/fragment/page/RootlessDumpPage$5$1;->val$exported:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcn/mhook/widget/GlassToast;->success(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 204
    :cond_0
    iget-object v0, p0, Lcn/mhook/fragment/page/RootlessDumpPage$5$1;->this$1:Lcn/mhook/fragment/page/RootlessDumpPage$5;

    iget-object v0, v0, Lcn/mhook/fragment/page/RootlessDumpPage$5;->this$0:Lcn/mhook/fragment/page/RootlessDumpPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/RootlessDumpPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/RootlessDumpPage;)Landroid/app/Activity;

    move-result-object v0

    const-string/jumbo v1, "\u5bfc\u51fa\u5931\u8d25\uff0c\u8bf7\u67e5\u770b\u65e5\u5fd7"

    invoke-static {v0, v1}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
