.class Lcn/mhook/activity/SandboxDumpActivity$8$5;
.super Ljava/lang/Object;
.source "SandboxDumpActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/SandboxDumpActivity$8;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/activity/SandboxDumpActivity$8;


# direct methods
.method constructor <init>(Lcn/mhook/activity/SandboxDumpActivity$8;)V
    .locals 0

    .line 433
    iput-object p1, p0, Lcn/mhook/activity/SandboxDumpActivity$8$5;->this$1:Lcn/mhook/activity/SandboxDumpActivity$8;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 436
    iget-object v0, p0, Lcn/mhook/activity/SandboxDumpActivity$8$5;->this$1:Lcn/mhook/activity/SandboxDumpActivity$8;

    iget-object v0, v0, Lcn/mhook/activity/SandboxDumpActivity$8;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    const-string/jumbo v1, "\u6539\u4e3a\u8fd0\u884c\u6c99\u7bb1\u8131\u58f3..."

    invoke-static {v0, v1}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$mlogLine(Lcn/mhook/activity/SandboxDumpActivity;Ljava/lang/String;)V

    return-void
.end method
