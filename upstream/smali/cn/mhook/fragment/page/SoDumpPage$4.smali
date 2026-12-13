.class Lcn/mhook/fragment/page/SoDumpPage$4;
.super Ljava/lang/Object;
.source "SoDumpPage.java"

# interfaces
.implements Lcn/mhook/sodump/SoDumpHook$Listener;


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


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/SoDumpPage;)V
    .locals 0

    .line 150
    iput-object p1, p0, Lcn/mhook/fragment/page/SoDumpPage$4;->this$0:Lcn/mhook/fragment/page/SoDumpPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public isCancelled()Z
    .locals 1

    .line 175
    iget-object v0, p0, Lcn/mhook/fragment/page/SoDumpPage$4;->this$0:Lcn/mhook/fragment/page/SoDumpPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/SoDumpPage;->-$$Nest$fgetcancel(Lcn/mhook/fragment/page/SoDumpPage;)Z

    move-result v0

    return v0
.end method

.method public onLog(Ljava/lang/String;)V
    .locals 2

    .line 153
    iget-object v0, p0, Lcn/mhook/fragment/page/SoDumpPage$4;->this$0:Lcn/mhook/fragment/page/SoDumpPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/SoDumpPage;->-$$Nest$fgetui(Lcn/mhook/fragment/page/SoDumpPage;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcn/mhook/fragment/page/SoDumpPage$4$1;

    invoke-direct {v1, p0, p1}, Lcn/mhook/fragment/page/SoDumpPage$4$1;-><init>(Lcn/mhook/fragment/page/SoDumpPage$4;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onProgress(II)V
    .locals 2

    .line 163
    iget-object v0, p0, Lcn/mhook/fragment/page/SoDumpPage$4;->this$0:Lcn/mhook/fragment/page/SoDumpPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/SoDumpPage;->-$$Nest$fgetui(Lcn/mhook/fragment/page/SoDumpPage;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcn/mhook/fragment/page/SoDumpPage$4$2;

    invoke-direct {v1, p0, p2, p1}, Lcn/mhook/fragment/page/SoDumpPage$4$2;-><init>(Lcn/mhook/fragment/page/SoDumpPage$4;II)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
