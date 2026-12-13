.class Lcn/mhook/activity/debug/FridaDebugActivity$3$1;
.super Ljava/lang/Object;
.source "FridaDebugActivity.java"

# interfaces
.implements Lcn/mhook/activity/debug/FridaDebugActivity$Task;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/debug/FridaDebugActivity$3;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/activity/debug/FridaDebugActivity$3;

.field final synthetic val$pkg:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcn/mhook/activity/debug/FridaDebugActivity$3;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 92
    iput-object p1, p0, Lcn/mhook/activity/debug/FridaDebugActivity$3$1;->this$1:Lcn/mhook/activity/debug/FridaDebugActivity$3;

    iput-object p2, p0, Lcn/mhook/activity/debug/FridaDebugActivity$3$1;->val$pkg:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 95
    iget-object v0, p0, Lcn/mhook/activity/debug/FridaDebugActivity$3$1;->this$1:Lcn/mhook/activity/debug/FridaDebugActivity$3;

    iget-object v0, v0, Lcn/mhook/activity/debug/FridaDebugActivity$3;->this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

    iget-object v1, p0, Lcn/mhook/activity/debug/FridaDebugActivity$3$1;->this$1:Lcn/mhook/activity/debug/FridaDebugActivity$3;

    iget-object v1, v1, Lcn/mhook/activity/debug/FridaDebugActivity$3;->this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

    invoke-static {v1}, Lcn/mhook/activity/debug/FridaDebugActivity;->-$$Nest$mlogger(Lcn/mhook/activity/debug/FridaDebugActivity;)Lcn/mhook/debug/FridaServerManager$Progress;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v0, v2, v1}, Lcn/mhook/debug/GadgetManager;->deploy(Landroid/content/Context;Ljava/lang/String;Lcn/mhook/debug/FridaServerManager$Progress;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 96
    iget-object v0, p0, Lcn/mhook/activity/debug/FridaDebugActivity$3$1;->this$1:Lcn/mhook/activity/debug/FridaDebugActivity$3;

    iget-object v0, v0, Lcn/mhook/activity/debug/FridaDebugActivity$3;->this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

    const-string/jumbo v1, "\u90e8\u7f72\u5931\u8d25\uff0c\u5df2\u4e2d\u6b62"

    invoke-static {v0, v1}, Lcn/mhook/activity/debug/FridaDebugActivity;->-$$Nest$mappendLog(Lcn/mhook/activity/debug/FridaDebugActivity;Ljava/lang/String;)V

    return-void

    .line 99
    :cond_0
    iget-object v0, p0, Lcn/mhook/activity/debug/FridaDebugActivity$3$1;->this$1:Lcn/mhook/activity/debug/FridaDebugActivity$3;

    iget-object v0, v0, Lcn/mhook/activity/debug/FridaDebugActivity$3;->this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

    iget-object v1, p0, Lcn/mhook/activity/debug/FridaDebugActivity$3$1;->val$pkg:Ljava/lang/String;

    iget-object v2, p0, Lcn/mhook/activity/debug/FridaDebugActivity$3$1;->this$1:Lcn/mhook/activity/debug/FridaDebugActivity$3;

    iget-object v2, v2, Lcn/mhook/activity/debug/FridaDebugActivity$3;->this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

    invoke-static {v2}, Lcn/mhook/activity/debug/FridaDebugActivity;->-$$Nest$mlogger(Lcn/mhook/activity/debug/FridaDebugActivity;)Lcn/mhook/debug/FridaServerManager$Progress;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcn/mhook/debug/GadgetManager;->inject(Landroid/content/Context;Ljava/lang/String;Lcn/mhook/debug/FridaServerManager$Progress;)Z

    .line 100
    iget-object v0, p0, Lcn/mhook/activity/debug/FridaDebugActivity$3$1;->this$1:Lcn/mhook/activity/debug/FridaDebugActivity$3;

    iget-object v0, v0, Lcn/mhook/activity/debug/FridaDebugActivity$3;->this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

    const-string/jumbo v1, "\u63d0\u793a\uff1a\u82e5\u76ee\u6807 App \u6b63\u5728\u8fd0\u884c\uff0c\u8bf7\u91cd\u542f\u5b83\u4f7f\u6ce8\u5165\u751f\u6548"

    invoke-static {v0, v1}, Lcn/mhook/activity/debug/FridaDebugActivity;->-$$Nest$mappendLog(Lcn/mhook/activity/debug/FridaDebugActivity;Ljava/lang/String;)V

    return-void
.end method
