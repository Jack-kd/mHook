.class Lcn/mhook/activity/debug/FridaTaskActivity$18;
.super Ljava/lang/Object;
.source "FridaTaskActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/debug/FridaTaskActivity;->readOut()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/debug/FridaTaskActivity;


# direct methods
.method constructor <init>(Lcn/mhook/activity/debug/FridaTaskActivity;)V
    .locals 0

    .line 487
    iput-object p1, p0, Lcn/mhook/activity/debug/FridaTaskActivity$18;->this$0:Lcn/mhook/activity/debug/FridaTaskActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 490
    invoke-static {}, Lcn/mhook/debug/GadgetManager;->readLogcatOutput()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 491
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 492
    :cond_0
    const-string v0, "(\u6682\u65e0\u8f93\u51fa)\n\u63d0\u793a\uff1a\u91cd\u542f\u76ee\u6807 App \u540e\u70b9\u5237\u65b0"

    .line 495
    :cond_1
    iget-object v1, p0, Lcn/mhook/activity/debug/FridaTaskActivity$18;->this$0:Lcn/mhook/activity/debug/FridaTaskActivity;

    invoke-static {v1}, Lcn/mhook/activity/debug/FridaTaskActivity;->-$$Nest$fgetmain(Lcn/mhook/activity/debug/FridaTaskActivity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcn/mhook/activity/debug/FridaTaskActivity$18$1;

    invoke-direct {v2, p0, v0}, Lcn/mhook/activity/debug/FridaTaskActivity$18$1;-><init>(Lcn/mhook/activity/debug/FridaTaskActivity$18;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
