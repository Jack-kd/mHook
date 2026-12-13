.class Lcn/mhook/activity/debug/FridaAiActivity$8;
.super Ljava/lang/Object;
.source "FridaAiActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/debug/FridaAiActivity;->showAppPicker()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/debug/FridaAiActivity;


# direct methods
.method constructor <init>(Lcn/mhook/activity/debug/FridaAiActivity;)V
    .locals 0

    .line 170
    iput-object p1, p0, Lcn/mhook/activity/debug/FridaAiActivity$8;->this$0:Lcn/mhook/activity/debug/FridaAiActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 173
    iget-object v0, p0, Lcn/mhook/activity/debug/FridaAiActivity$8;->this$0:Lcn/mhook/activity/debug/FridaAiActivity;

    invoke-static {v0}, Lcn/mhook/activity/debug/FridaAiActivity;->-$$Nest$mloadInstalledApps(Lcn/mhook/activity/debug/FridaAiActivity;)Ljava/util/List;

    move-result-object v0

    .line 174
    iget-object v1, p0, Lcn/mhook/activity/debug/FridaAiActivity$8;->this$0:Lcn/mhook/activity/debug/FridaAiActivity;

    new-instance v2, Lcn/mhook/activity/debug/FridaAiActivity$8$1;

    invoke-direct {v2, p0, v0}, Lcn/mhook/activity/debug/FridaAiActivity$8$1;-><init>(Lcn/mhook/activity/debug/FridaAiActivity$8;Ljava/util/List;)V

    invoke-virtual {v1, v2}, Lcn/mhook/activity/debug/FridaAiActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
