.class Lcn/mhook/activity/debug/FridaNativeActivity$30;
.super Ljava/lang/Object;
.source "FridaNativeActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/debug/FridaNativeActivity;->doInject()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/debug/FridaNativeActivity;

.field final synthetic val$script:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcn/mhook/activity/debug/FridaNativeActivity;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 538
    iput-object p1, p0, Lcn/mhook/activity/debug/FridaNativeActivity$30;->this$0:Lcn/mhook/activity/debug/FridaNativeActivity;

    iput-object p2, p0, Lcn/mhook/activity/debug/FridaNativeActivity$30;->val$script:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 541
    iget-object v0, p0, Lcn/mhook/activity/debug/FridaNativeActivity$30;->this$0:Lcn/mhook/activity/debug/FridaNativeActivity;

    iget-object v1, p0, Lcn/mhook/activity/debug/FridaNativeActivity$30;->val$script:Ljava/lang/String;

    invoke-static {v0}, Lcn/mhook/activity/debug/FridaNativeActivity;->-$$Nest$mlogger(Lcn/mhook/activity/debug/FridaNativeActivity;)Lcn/mhook/debug/FridaServerManager$Progress;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcn/mhook/debug/GadgetManager;->deploy(Landroid/content/Context;Ljava/lang/String;Lcn/mhook/debug/FridaServerManager$Progress;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 542
    iget-object v0, p0, Lcn/mhook/activity/debug/FridaNativeActivity$30;->this$0:Lcn/mhook/activity/debug/FridaNativeActivity;

    const-string/jumbo v1, "\u90e8\u7f72\u5931\u8d25\uff0c\u5df2\u4e2d\u6b62"

    invoke-static {v0, v1}, Lcn/mhook/activity/debug/FridaNativeActivity;->-$$Nest$mappendLog(Lcn/mhook/activity/debug/FridaNativeActivity;Ljava/lang/String;)V

    return-void

    .line 545
    :cond_0
    iget-object v0, p0, Lcn/mhook/activity/debug/FridaNativeActivity$30;->this$0:Lcn/mhook/activity/debug/FridaNativeActivity;

    invoke-static {v0}, Lcn/mhook/activity/debug/FridaNativeActivity;->-$$Nest$fgetpkg(Lcn/mhook/activity/debug/FridaNativeActivity;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcn/mhook/activity/debug/FridaNativeActivity$30;->this$0:Lcn/mhook/activity/debug/FridaNativeActivity;

    invoke-static {v2}, Lcn/mhook/activity/debug/FridaNativeActivity;->-$$Nest$mlogger(Lcn/mhook/activity/debug/FridaNativeActivity;)Lcn/mhook/debug/FridaServerManager$Progress;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcn/mhook/debug/GadgetManager;->inject(Landroid/content/Context;Ljava/lang/String;Lcn/mhook/debug/FridaServerManager$Progress;)Z

    .line 546
    iget-object v0, p0, Lcn/mhook/activity/debug/FridaNativeActivity$30;->this$0:Lcn/mhook/activity/debug/FridaNativeActivity;

    const-string/jumbo v1, "\u8bf7\u91cd\u542f\u76ee\u6807 App\uff0c\u7b49\u5176\u542f\u52a8\u5b8c\u6210\u540e\u518d\u70b9\u300c\u5237\u65b0\u8f93\u51fa\u300d"

    invoke-static {v0, v1}, Lcn/mhook/activity/debug/FridaNativeActivity;->-$$Nest$mappendLog(Lcn/mhook/activity/debug/FridaNativeActivity;Ljava/lang/String;)V

    return-void
.end method
