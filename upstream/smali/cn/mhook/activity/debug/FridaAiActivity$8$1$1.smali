.class Lcn/mhook/activity/debug/FridaAiActivity$8$1$1;
.super Ljava/lang/Object;
.source "FridaAiActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/debug/FridaAiActivity$8$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcn/mhook/activity/debug/FridaAiActivity$8$1;


# direct methods
.method constructor <init>(Lcn/mhook/activity/debug/FridaAiActivity$8$1;)V
    .locals 0

    .line 183
    iput-object p1, p0, Lcn/mhook/activity/debug/FridaAiActivity$8$1$1;->this$2:Lcn/mhook/activity/debug/FridaAiActivity$8$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 186
    iget-object p1, p0, Lcn/mhook/activity/debug/FridaAiActivity$8$1$1;->this$2:Lcn/mhook/activity/debug/FridaAiActivity$8$1;

    iget-object p1, p1, Lcn/mhook/activity/debug/FridaAiActivity$8$1;->val$apps:Ljava/util/List;

    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcn/mhook/activity/debug/FridaAiActivity$AppInfo;

    .line 187
    iget-object p2, p0, Lcn/mhook/activity/debug/FridaAiActivity$8$1$1;->this$2:Lcn/mhook/activity/debug/FridaAiActivity$8$1;

    iget-object p2, p2, Lcn/mhook/activity/debug/FridaAiActivity$8$1;->this$1:Lcn/mhook/activity/debug/FridaAiActivity$8;

    iget-object p2, p2, Lcn/mhook/activity/debug/FridaAiActivity$8;->this$0:Lcn/mhook/activity/debug/FridaAiActivity;

    iget-object v0, p1, Lcn/mhook/activity/debug/FridaAiActivity$AppInfo;->pkg:Ljava/lang/String;

    invoke-static {p2, v0}, Lcn/mhook/activity/debug/FridaAiActivity;->-$$Nest$fputappPkg(Lcn/mhook/activity/debug/FridaAiActivity;Ljava/lang/String;)V

    .line 188
    iget-object p2, p0, Lcn/mhook/activity/debug/FridaAiActivity$8$1$1;->this$2:Lcn/mhook/activity/debug/FridaAiActivity$8$1;

    iget-object p2, p2, Lcn/mhook/activity/debug/FridaAiActivity$8$1;->this$1:Lcn/mhook/activity/debug/FridaAiActivity$8;

    iget-object p2, p2, Lcn/mhook/activity/debug/FridaAiActivity$8;->this$0:Lcn/mhook/activity/debug/FridaAiActivity;

    iget-object p1, p1, Lcn/mhook/activity/debug/FridaAiActivity$AppInfo;->name:Ljava/lang/String;

    invoke-static {p2, p1}, Lcn/mhook/activity/debug/FridaAiActivity;->-$$Nest$fputappName(Lcn/mhook/activity/debug/FridaAiActivity;Ljava/lang/String;)V

    .line 189
    iget-object p1, p0, Lcn/mhook/activity/debug/FridaAiActivity$8$1$1;->this$2:Lcn/mhook/activity/debug/FridaAiActivity$8$1;

    iget-object p1, p1, Lcn/mhook/activity/debug/FridaAiActivity$8$1;->this$1:Lcn/mhook/activity/debug/FridaAiActivity$8;

    iget-object p1, p1, Lcn/mhook/activity/debug/FridaAiActivity$8;->this$0:Lcn/mhook/activity/debug/FridaAiActivity;

    invoke-static {p1}, Lcn/mhook/activity/debug/FridaAiActivity;->-$$Nest$mupdateTitle(Lcn/mhook/activity/debug/FridaAiActivity;)V

    return-void
.end method
