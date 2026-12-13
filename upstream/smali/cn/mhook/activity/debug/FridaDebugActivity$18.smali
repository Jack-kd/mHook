.class Lcn/mhook/activity/debug/FridaDebugActivity$18;
.super Ljava/lang/Object;
.source "FridaDebugActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/debug/FridaDebugActivity;->showAppPicker()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/debug/FridaDebugActivity;


# direct methods
.method constructor <init>(Lcn/mhook/activity/debug/FridaDebugActivity;)V
    .locals 0

    .line 426
    iput-object p1, p0, Lcn/mhook/activity/debug/FridaDebugActivity$18;->this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 429
    iget-object v0, p0, Lcn/mhook/activity/debug/FridaDebugActivity$18;->this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

    invoke-static {v0}, Lcn/mhook/activity/debug/FridaDebugActivity;->-$$Nest$mloadInstalledApps(Lcn/mhook/activity/debug/FridaDebugActivity;)Ljava/util/List;

    move-result-object v0

    .line 430
    iget-object v1, p0, Lcn/mhook/activity/debug/FridaDebugActivity$18;->this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

    invoke-static {v1}, Lcn/mhook/activity/debug/FridaDebugActivity;->-$$Nest$fgetmain(Lcn/mhook/activity/debug/FridaDebugActivity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcn/mhook/activity/debug/FridaDebugActivity$18$1;

    invoke-direct {v2, p0, v0}, Lcn/mhook/activity/debug/FridaDebugActivity$18$1;-><init>(Lcn/mhook/activity/debug/FridaDebugActivity$18;Ljava/util/List;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
