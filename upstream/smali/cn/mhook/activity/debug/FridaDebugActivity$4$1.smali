.class Lcn/mhook/activity/debug/FridaDebugActivity$4$1;
.super Ljava/lang/Object;
.source "FridaDebugActivity.java"

# interfaces
.implements Lcn/mhook/activity/debug/FridaDebugActivity$Task;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/debug/FridaDebugActivity$4;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/activity/debug/FridaDebugActivity$4;

.field final synthetic val$pkg:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcn/mhook/activity/debug/FridaDebugActivity$4;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 113
    iput-object p1, p0, Lcn/mhook/activity/debug/FridaDebugActivity$4$1;->this$1:Lcn/mhook/activity/debug/FridaDebugActivity$4;

    iput-object p2, p0, Lcn/mhook/activity/debug/FridaDebugActivity$4$1;->val$pkg:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 116
    iget-object v0, p0, Lcn/mhook/activity/debug/FridaDebugActivity$4$1;->val$pkg:Ljava/lang/String;

    iget-object v1, p0, Lcn/mhook/activity/debug/FridaDebugActivity$4$1;->this$1:Lcn/mhook/activity/debug/FridaDebugActivity$4;

    iget-object v1, v1, Lcn/mhook/activity/debug/FridaDebugActivity$4;->this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

    invoke-static {v1}, Lcn/mhook/activity/debug/FridaDebugActivity;->-$$Nest$mlogger(Lcn/mhook/activity/debug/FridaDebugActivity;)Lcn/mhook/debug/FridaServerManager$Progress;

    move-result-object v1

    invoke-static {v0, v1}, Lcn/mhook/debug/GadgetManager;->uninject(Ljava/lang/String;Lcn/mhook/debug/FridaServerManager$Progress;)Z

    return-void
.end method
