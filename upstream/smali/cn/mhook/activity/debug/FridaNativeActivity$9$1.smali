.class Lcn/mhook/activity/debug/FridaNativeActivity$9$1;
.super Ljava/lang/Object;
.source "FridaNativeActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/debug/FridaNativeActivity$9;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/activity/debug/FridaNativeActivity$9;


# direct methods
.method constructor <init>(Lcn/mhook/activity/debug/FridaNativeActivity$9;)V
    .locals 0

    .line 143
    iput-object p1, p0, Lcn/mhook/activity/debug/FridaNativeActivity$9$1;->this$1:Lcn/mhook/activity/debug/FridaNativeActivity$9;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 146
    iget-object v0, p0, Lcn/mhook/activity/debug/FridaNativeActivity$9$1;->this$1:Lcn/mhook/activity/debug/FridaNativeActivity$9;

    iget-object v0, v0, Lcn/mhook/activity/debug/FridaNativeActivity$9;->this$0:Lcn/mhook/activity/debug/FridaNativeActivity;

    invoke-static {v0}, Lcn/mhook/activity/debug/FridaNativeActivity;->-$$Nest$fgetpkg(Lcn/mhook/activity/debug/FridaNativeActivity;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcn/mhook/activity/debug/FridaNativeActivity$9$1;->this$1:Lcn/mhook/activity/debug/FridaNativeActivity$9;

    iget-object v1, v1, Lcn/mhook/activity/debug/FridaNativeActivity$9;->this$0:Lcn/mhook/activity/debug/FridaNativeActivity;

    invoke-static {v1}, Lcn/mhook/activity/debug/FridaNativeActivity;->-$$Nest$mlogger(Lcn/mhook/activity/debug/FridaNativeActivity;)Lcn/mhook/debug/FridaServerManager$Progress;

    move-result-object v1

    invoke-static {v0, v1}, Lcn/mhook/debug/GadgetManager;->exportCallLogJson(Ljava/lang/String;Lcn/mhook/debug/FridaServerManager$Progress;)Ljava/io/File;

    return-void
.end method
