.class Lcn/mhook/activity/debug/FridaNativeActivity$20$1;
.super Ljava/lang/Object;
.source "FridaNativeActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/debug/FridaNativeActivity$20;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/activity/debug/FridaNativeActivity$20;


# direct methods
.method constructor <init>(Lcn/mhook/activity/debug/FridaNativeActivity$20;)V
    .locals 0

    .line 247
    iput-object p1, p0, Lcn/mhook/activity/debug/FridaNativeActivity$20$1;->this$1:Lcn/mhook/activity/debug/FridaNativeActivity$20;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 250
    iget-object v0, p0, Lcn/mhook/activity/debug/FridaNativeActivity$20$1;->this$1:Lcn/mhook/activity/debug/FridaNativeActivity$20;

    iget-object v0, v0, Lcn/mhook/activity/debug/FridaNativeActivity$20;->this$0:Lcn/mhook/activity/debug/FridaNativeActivity;

    invoke-static {v0}, Lcn/mhook/activity/debug/FridaNativeActivity;->-$$Nest$mlogger(Lcn/mhook/activity/debug/FridaNativeActivity;)Lcn/mhook/debug/FridaServerManager$Progress;

    move-result-object v0

    invoke-static {v0}, Lcn/mhook/debug/GadgetManager;->disableJdwp(Lcn/mhook/debug/FridaServerManager$Progress;)Z

    return-void
.end method
