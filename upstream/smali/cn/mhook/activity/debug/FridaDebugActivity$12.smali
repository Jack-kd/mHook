.class Lcn/mhook/activity/debug/FridaDebugActivity$12;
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

    .line 227
    iput-object p1, p0, Lcn/mhook/activity/debug/FridaDebugActivity$12;->this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 230
    iget-object p1, p0, Lcn/mhook/activity/debug/FridaDebugActivity$12;->this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

    invoke-static {p1}, Lcn/mhook/activity/debug/FridaDebugActivity;->-$$Nest$fgetselectedPkg(Lcn/mhook/activity/debug/FridaDebugActivity;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 231
    iget-object p1, p0, Lcn/mhook/activity/debug/FridaDebugActivity$12;->this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

    const-string/jumbo v0, "\u8bf7\u5148\u9009\u62e9\u76ee\u6807\u5e94\u7528"

    invoke-static {p1, v0}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 234
    :cond_0
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcn/mhook/activity/debug/FridaDebugActivity$12;->this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

    const-class v1, Lcn/mhook/activity/debug/BreakpointActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 236
    iget-object v0, p0, Lcn/mhook/activity/debug/FridaDebugActivity$12;->this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

    invoke-static {v0}, Lcn/mhook/activity/debug/FridaDebugActivity;->-$$Nest$fgetselectedPkg(Lcn/mhook/activity/debug/FridaDebugActivity;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "pkg"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 237
    iget-object v0, p0, Lcn/mhook/activity/debug/FridaDebugActivity$12;->this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

    invoke-static {v0}, Lcn/mhook/activity/debug/FridaDebugActivity;->-$$Nest$fgetselectedAppName(Lcn/mhook/activity/debug/FridaDebugActivity;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "name"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 238
    iget-object v0, p0, Lcn/mhook/activity/debug/FridaDebugActivity$12;->this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

    invoke-virtual {v0, p1}, Lcn/mhook/activity/debug/FridaDebugActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
