.class Lcn/mhook/activity/SandboxDumpActivity$6$7;
.super Ljava/lang/Object;
.source "SandboxDumpActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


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

.field final synthetic val$t:Ljava/lang/Throwable;


# direct methods
.method constructor <init>(Lcn/mhook/activity/SandboxDumpActivity$6;Ljava/lang/Throwable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 269
    iput-object p1, p0, Lcn/mhook/activity/SandboxDumpActivity$6$7;->this$1:Lcn/mhook/activity/SandboxDumpActivity$6;

    iput-object p2, p0, Lcn/mhook/activity/SandboxDumpActivity$6$7;->val$t:Ljava/lang/Throwable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 272
    iget-object v0, p0, Lcn/mhook/activity/SandboxDumpActivity$6$7;->this$1:Lcn/mhook/activity/SandboxDumpActivity$6;

    iget-object v0, v0, Lcn/mhook/activity/SandboxDumpActivity$6;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    iget-object v1, p0, Lcn/mhook/activity/SandboxDumpActivity$6$7;->val$t:Ljava/lang/Throwable;

    invoke-static {v1}, Lcn/mhook/npatch/Err;->brief(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$msetStatus(Lcn/mhook/activity/SandboxDumpActivity;Ljava/lang/String;)V

    .line 273
    iget-object v0, p0, Lcn/mhook/activity/SandboxDumpActivity$6$7;->this$1:Lcn/mhook/activity/SandboxDumpActivity$6;

    iget-object v0, v0, Lcn/mhook/activity/SandboxDumpActivity$6;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    iget-object v1, p0, Lcn/mhook/activity/SandboxDumpActivity$6$7;->val$t:Ljava/lang/Throwable;

    invoke-static {v1}, Lcn/mhook/npatch/Err;->brief(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$mlogLine(Lcn/mhook/activity/SandboxDumpActivity;Ljava/lang/String;)V

    .line 274
    iget-object v0, p0, Lcn/mhook/activity/SandboxDumpActivity$6$7;->this$1:Lcn/mhook/activity/SandboxDumpActivity$6;

    iget-object v0, v0, Lcn/mhook/activity/SandboxDumpActivity$6;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    invoke-static {v0}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$mreset(Lcn/mhook/activity/SandboxDumpActivity;)V

    return-void
.end method
