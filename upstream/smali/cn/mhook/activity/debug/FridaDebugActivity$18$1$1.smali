.class Lcn/mhook/activity/debug/FridaDebugActivity$18$1$1;
.super Ljava/lang/Object;
.source "FridaDebugActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/debug/FridaDebugActivity$18$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcn/mhook/activity/debug/FridaDebugActivity$18$1;


# direct methods
.method constructor <init>(Lcn/mhook/activity/debug/FridaDebugActivity$18$1;)V
    .locals 0

    .line 440
    iput-object p1, p0, Lcn/mhook/activity/debug/FridaDebugActivity$18$1$1;->this$2:Lcn/mhook/activity/debug/FridaDebugActivity$18$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 443
    iget-object p1, p0, Lcn/mhook/activity/debug/FridaDebugActivity$18$1$1;->this$2:Lcn/mhook/activity/debug/FridaDebugActivity$18$1;

    iget-object p1, p1, Lcn/mhook/activity/debug/FridaDebugActivity$18$1;->val$apps:Ljava/util/List;

    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcn/mhook/activity/debug/FridaDebugActivity$AppInfo;

    .line 444
    iget-object p2, p0, Lcn/mhook/activity/debug/FridaDebugActivity$18$1$1;->this$2:Lcn/mhook/activity/debug/FridaDebugActivity$18$1;

    iget-object p2, p2, Lcn/mhook/activity/debug/FridaDebugActivity$18$1;->this$1:Lcn/mhook/activity/debug/FridaDebugActivity$18;

    iget-object p2, p2, Lcn/mhook/activity/debug/FridaDebugActivity$18;->this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

    iget-object v0, p1, Lcn/mhook/activity/debug/FridaDebugActivity$AppInfo;->pkg:Ljava/lang/String;

    invoke-static {p2, v0}, Lcn/mhook/activity/debug/FridaDebugActivity;->-$$Nest$fputselectedPkg(Lcn/mhook/activity/debug/FridaDebugActivity;Ljava/lang/String;)V

    .line 445
    iget-object p2, p0, Lcn/mhook/activity/debug/FridaDebugActivity$18$1$1;->this$2:Lcn/mhook/activity/debug/FridaDebugActivity$18$1;

    iget-object p2, p2, Lcn/mhook/activity/debug/FridaDebugActivity$18$1;->this$1:Lcn/mhook/activity/debug/FridaDebugActivity$18;

    iget-object p2, p2, Lcn/mhook/activity/debug/FridaDebugActivity$18;->this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

    iget-object v0, p1, Lcn/mhook/activity/debug/FridaDebugActivity$AppInfo;->name:Ljava/lang/String;

    invoke-static {p2, v0}, Lcn/mhook/activity/debug/FridaDebugActivity;->-$$Nest$fputselectedAppName(Lcn/mhook/activity/debug/FridaDebugActivity;Ljava/lang/String;)V

    .line 446
    iget-object p2, p0, Lcn/mhook/activity/debug/FridaDebugActivity$18$1$1;->this$2:Lcn/mhook/activity/debug/FridaDebugActivity$18$1;

    iget-object p2, p2, Lcn/mhook/activity/debug/FridaDebugActivity$18$1;->this$1:Lcn/mhook/activity/debug/FridaDebugActivity$18;

    iget-object p2, p2, Lcn/mhook/activity/debug/FridaDebugActivity$18;->this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

    iget-object v0, p1, Lcn/mhook/activity/debug/FridaDebugActivity$AppInfo;->pkg:Ljava/lang/String;

    iget-object v1, p1, Lcn/mhook/activity/debug/FridaDebugActivity$AppInfo;->name:Ljava/lang/String;

    invoke-static {p2, v0, v1}, Lcn/mhook/activity/debug/FridaDebugActivity;->-$$Nest$mupdateTargetLabel(Lcn/mhook/activity/debug/FridaDebugActivity;Ljava/lang/String;Ljava/lang/String;)V

    .line 447
    iget-object p2, p0, Lcn/mhook/activity/debug/FridaDebugActivity$18$1$1;->this$2:Lcn/mhook/activity/debug/FridaDebugActivity$18$1;

    iget-object p2, p2, Lcn/mhook/activity/debug/FridaDebugActivity$18$1;->this$1:Lcn/mhook/activity/debug/FridaDebugActivity$18;

    iget-object p2, p2, Lcn/mhook/activity/debug/FridaDebugActivity$18;->this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "\u5df2\u9009\u62e9\uff1a"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p1, p1, Lcn/mhook/activity/debug/FridaDebugActivity$AppInfo;->name:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lcn/mhook/widget/GlassToast;->info(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
