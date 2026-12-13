.class Lcn/mhook/activity/SandboxDumpActivity$6$1;
.super Ljava/lang/Object;
.source "SandboxDumpActivity.java"

# interfaces
.implements Lcn/mhook/npatch/EbpfDumper$Log;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/SandboxDumpActivity$6;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/activity/SandboxDumpActivity$6;


# direct methods
.method constructor <init>(Lcn/mhook/activity/SandboxDumpActivity$6;)V
    .locals 0

    .line 172
    iput-object p1, p0, Lcn/mhook/activity/SandboxDumpActivity$6$1;->this$1:Lcn/mhook/activity/SandboxDumpActivity$6;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public log(Ljava/lang/String;)V
    .locals 2

    .line 175
    iget-object v0, p0, Lcn/mhook/activity/SandboxDumpActivity$6$1;->this$1:Lcn/mhook/activity/SandboxDumpActivity$6;

    iget-object v0, v0, Lcn/mhook/activity/SandboxDumpActivity$6;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    invoke-static {v0}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$fgethandler(Lcn/mhook/activity/SandboxDumpActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcn/mhook/activity/SandboxDumpActivity$6$1$1;

    invoke-direct {v1, p0, p1}, Lcn/mhook/activity/SandboxDumpActivity$6$1$1;-><init>(Lcn/mhook/activity/SandboxDumpActivity$6$1;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
