.class Lcn/mhook/fragment/page/SandboxPage$5$2;
.super Ljava/lang/Object;
.source "SandboxPage.java"

# interfaces
.implements Lcn/mhook/npatch/EbpfDumper$Tick;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/SandboxPage$5;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/fragment/page/SandboxPage$5;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/SandboxPage$5;)V
    .locals 0

    .line 195
    iput-object p1, p0, Lcn/mhook/fragment/page/SandboxPage$5$2;->this$1:Lcn/mhook/fragment/page/SandboxPage$5;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTick(I)V
    .locals 2

    .line 199
    iget-object v0, p0, Lcn/mhook/fragment/page/SandboxPage$5$2;->this$1:Lcn/mhook/fragment/page/SandboxPage$5;

    iget-object v0, v0, Lcn/mhook/fragment/page/SandboxPage$5;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$fgethandler(Lcn/mhook/fragment/page/SandboxPage;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcn/mhook/fragment/page/SandboxPage$5$2$1;

    invoke-direct {v1, p0, p1}, Lcn/mhook/fragment/page/SandboxPage$5$2$1;-><init>(Lcn/mhook/fragment/page/SandboxPage$5$2;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
