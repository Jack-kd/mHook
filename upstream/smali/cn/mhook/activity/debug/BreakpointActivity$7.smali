.class Lcn/mhook/activity/debug/BreakpointActivity$7;
.super Ljava/lang/Object;
.source "BreakpointActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/debug/BreakpointActivity;->injectAll()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/debug/BreakpointActivity;

.field final synthetic val$fbypass:Z

.field final synthetic val$tasks:Ljava/util/List;


# direct methods
.method constructor <init>(Lcn/mhook/activity/debug/BreakpointActivity;Ljava/util/List;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 209
    iput-object p1, p0, Lcn/mhook/activity/debug/BreakpointActivity$7;->this$0:Lcn/mhook/activity/debug/BreakpointActivity;

    iput-object p2, p0, Lcn/mhook/activity/debug/BreakpointActivity$7;->val$tasks:Ljava/util/List;

    iput-boolean p3, p0, Lcn/mhook/activity/debug/BreakpointActivity$7;->val$fbypass:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 212
    iget-object v0, p0, Lcn/mhook/activity/debug/BreakpointActivity$7;->val$tasks:Ljava/util/List;

    iget-boolean v1, p0, Lcn/mhook/activity/debug/BreakpointActivity$7;->val$fbypass:Z

    invoke-static {v0, v1}, Lcn/mhook/debug/HookScriptBuilder;->buildMulti(Ljava/util/List;Z)Ljava/lang/String;

    move-result-object v0

    .line 213
    iget-object v1, p0, Lcn/mhook/activity/debug/BreakpointActivity$7;->this$0:Lcn/mhook/activity/debug/BreakpointActivity;

    invoke-static {v1}, Lcn/mhook/activity/debug/BreakpointActivity;->-$$Nest$mlogger(Lcn/mhook/activity/debug/BreakpointActivity;)Lcn/mhook/debug/FridaServerManager$Progress;

    move-result-object v2

    invoke-static {v1, v0, v2}, Lcn/mhook/debug/GadgetManager;->deploy(Landroid/content/Context;Ljava/lang/String;Lcn/mhook/debug/FridaServerManager$Progress;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 214
    iget-object v0, p0, Lcn/mhook/activity/debug/BreakpointActivity$7;->this$0:Lcn/mhook/activity/debug/BreakpointActivity;

    const-string/jumbo v1, "\u90e8\u7f72\u5931\u8d25\uff0c\u5df2\u4e2d\u6b62"

    invoke-static {v0, v1}, Lcn/mhook/activity/debug/BreakpointActivity;->-$$Nest$mappendLog(Lcn/mhook/activity/debug/BreakpointActivity;Ljava/lang/String;)V

    return-void

    .line 217
    :cond_0
    iget-object v0, p0, Lcn/mhook/activity/debug/BreakpointActivity$7;->this$0:Lcn/mhook/activity/debug/BreakpointActivity;

    invoke-static {v0}, Lcn/mhook/activity/debug/BreakpointActivity;->-$$Nest$fgetpkg(Lcn/mhook/activity/debug/BreakpointActivity;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcn/mhook/activity/debug/BreakpointActivity$7;->this$0:Lcn/mhook/activity/debug/BreakpointActivity;

    invoke-static {v2}, Lcn/mhook/activity/debug/BreakpointActivity;->-$$Nest$mlogger(Lcn/mhook/activity/debug/BreakpointActivity;)Lcn/mhook/debug/FridaServerManager$Progress;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcn/mhook/debug/GadgetManager;->inject(Landroid/content/Context;Ljava/lang/String;Lcn/mhook/debug/FridaServerManager$Progress;)Z

    .line 218
    iget-object v0, p0, Lcn/mhook/activity/debug/BreakpointActivity$7;->this$0:Lcn/mhook/activity/debug/BreakpointActivity;

    const-string/jumbo v1, "\u8bf7\u91cd\u542f\u76ee\u6807 App\uff0c\u518d\u70b9\u300c\u5237\u65b0\u8f93\u51fa\u300d"

    invoke-static {v0, v1}, Lcn/mhook/activity/debug/BreakpointActivity;->-$$Nest$mappendLog(Lcn/mhook/activity/debug/BreakpointActivity;Ljava/lang/String;)V

    return-void
.end method
