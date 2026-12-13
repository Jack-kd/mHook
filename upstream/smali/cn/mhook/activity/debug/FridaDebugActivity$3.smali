.class Lcn/mhook/activity/debug/FridaDebugActivity$3;
.super Ljava/lang/Object;
.source "FridaDebugActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/debug/FridaDebugActivity;->onCreate(Landroid/os/Bundle;)V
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

    .line 84
    iput-object p1, p0, Lcn/mhook/activity/debug/FridaDebugActivity$3;->this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 87
    iget-object p1, p0, Lcn/mhook/activity/debug/FridaDebugActivity$3;->this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

    invoke-static {p1}, Lcn/mhook/activity/debug/FridaDebugActivity;->-$$Nest$fgetselectedPkg(Lcn/mhook/activity/debug/FridaDebugActivity;)Ljava/lang/String;

    move-result-object p1

    .line 88
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 89
    iget-object p1, p0, Lcn/mhook/activity/debug/FridaDebugActivity$3;->this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

    const-string/jumbo v0, "\u8bf7\u5148\u9009\u62e9\u76ee\u6807\u5e94\u7528"

    invoke-static {p1, v0}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 92
    :cond_0
    iget-object v0, p0, Lcn/mhook/activity/debug/FridaDebugActivity$3;->this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u6ce8\u5165 gadget \u2192 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcn/mhook/activity/debug/FridaDebugActivity$3$1;

    invoke-direct {v2, p0, p1}, Lcn/mhook/activity/debug/FridaDebugActivity$3$1;-><init>(Lcn/mhook/activity/debug/FridaDebugActivity$3;Ljava/lang/String;)V

    invoke-static {v0, v1, v2}, Lcn/mhook/activity/debug/FridaDebugActivity;->-$$Nest$mrunTask(Lcn/mhook/activity/debug/FridaDebugActivity;Ljava/lang/String;Lcn/mhook/activity/debug/FridaDebugActivity$Task;)V

    return-void
.end method
