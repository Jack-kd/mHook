.class Lcn/mhook/activity/debug/FridaNativeActivity$18$1;
.super Ljava/lang/Object;
.source "FridaNativeActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/debug/FridaNativeActivity$18;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/activity/debug/FridaNativeActivity$18;


# direct methods
.method constructor <init>(Lcn/mhook/activity/debug/FridaNativeActivity$18;)V
    .locals 0

    .line 221
    iput-object p1, p0, Lcn/mhook/activity/debug/FridaNativeActivity$18$1;->this$1:Lcn/mhook/activity/debug/FridaNativeActivity$18;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 224
    iget-object v0, p0, Lcn/mhook/activity/debug/FridaNativeActivity$18$1;->this$1:Lcn/mhook/activity/debug/FridaNativeActivity$18;

    iget-object v0, v0, Lcn/mhook/activity/debug/FridaNativeActivity$18;->this$0:Lcn/mhook/activity/debug/FridaNativeActivity;

    invoke-static {v0}, Lcn/mhook/activity/debug/FridaNativeActivity;->-$$Nest$fgetpkg(Lcn/mhook/activity/debug/FridaNativeActivity;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcn/mhook/activity/debug/FridaNativeActivity$18$1;->this$1:Lcn/mhook/activity/debug/FridaNativeActivity$18;

    iget-object v1, v1, Lcn/mhook/activity/debug/FridaNativeActivity$18;->this$0:Lcn/mhook/activity/debug/FridaNativeActivity;

    invoke-static {v1}, Lcn/mhook/activity/debug/FridaNativeActivity;->-$$Nest$mlogger(Lcn/mhook/activity/debug/FridaNativeActivity;)Lcn/mhook/debug/FridaServerManager$Progress;

    move-result-object v1

    invoke-static {v0, v1}, Lcn/mhook/debug/GadgetManager;->exportDumps(Ljava/lang/String;Lcn/mhook/debug/FridaServerManager$Progress;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 226
    iget-object v1, p0, Lcn/mhook/activity/debug/FridaNativeActivity$18$1;->this$1:Lcn/mhook/activity/debug/FridaNativeActivity$18;

    iget-object v1, v1, Lcn/mhook/activity/debug/FridaNativeActivity$18;->this$0:Lcn/mhook/activity/debug/FridaNativeActivity;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "\u5b8c\u6210\uff1a"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcn/mhook/activity/debug/FridaNativeActivity;->-$$Nest$mappendLog(Lcn/mhook/activity/debug/FridaNativeActivity;Ljava/lang/String;)V

    :cond_0
    return-void
.end method
