.class Lcn/mhook/activity/debug/FridaNativeActivity$31;
.super Ljava/lang/Object;
.source "FridaNativeActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/debug/FridaNativeActivity;->readOut()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/debug/FridaNativeActivity;


# direct methods
.method constructor <init>(Lcn/mhook/activity/debug/FridaNativeActivity;)V
    .locals 0

    .line 562
    iput-object p1, p0, Lcn/mhook/activity/debug/FridaNativeActivity$31;->this$0:Lcn/mhook/activity/debug/FridaNativeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 565
    iget-object v0, p0, Lcn/mhook/activity/debug/FridaNativeActivity$31;->this$0:Lcn/mhook/activity/debug/FridaNativeActivity;

    invoke-static {v0}, Lcn/mhook/activity/debug/FridaNativeActivity;->-$$Nest$fgetetFilter(Lcn/mhook/activity/debug/FridaNativeActivity;)Landroid/widget/EditText;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcn/mhook/activity/debug/FridaNativeActivity$31;->this$0:Lcn/mhook/activity/debug/FridaNativeActivity;

    invoke-static {v1}, Lcn/mhook/activity/debug/FridaNativeActivity;->-$$Nest$fgetfilterMode(Lcn/mhook/activity/debug/FridaNativeActivity;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcn/mhook/debug/GadgetManager;->readLogcatOutput(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 566
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 567
    :cond_0
    const-string v0, "(\u6682\u65e0\u8f93\u51fa)\n\u63d0\u793a\uff1a\u91cd\u542f\u76ee\u6807 App \u5e76\u7b49\u542f\u52a8\u5b8c\u6210\u540e\u70b9\u5237\u65b0"

    .line 570
    :cond_1
    iget-object v1, p0, Lcn/mhook/activity/debug/FridaNativeActivity$31;->this$0:Lcn/mhook/activity/debug/FridaNativeActivity;

    invoke-static {v1}, Lcn/mhook/activity/debug/FridaNativeActivity;->-$$Nest$fgetmain(Lcn/mhook/activity/debug/FridaNativeActivity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcn/mhook/activity/debug/FridaNativeActivity$31$1;

    invoke-direct {v2, p0, v0}, Lcn/mhook/activity/debug/FridaNativeActivity$31$1;-><init>(Lcn/mhook/activity/debug/FridaNativeActivity$31;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
