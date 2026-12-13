.class Lcn/mhook/activity/debug/BreakpointActivity$3$1;
.super Ljava/lang/Object;
.source "BreakpointActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/debug/BreakpointActivity$3;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/activity/debug/BreakpointActivity$3;


# direct methods
.method constructor <init>(Lcn/mhook/activity/debug/BreakpointActivity$3;)V
    .locals 0

    .line 77
    iput-object p1, p0, Lcn/mhook/activity/debug/BreakpointActivity$3$1;->this$1:Lcn/mhook/activity/debug/BreakpointActivity$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 80
    iget-object v0, p0, Lcn/mhook/activity/debug/BreakpointActivity$3$1;->this$1:Lcn/mhook/activity/debug/BreakpointActivity$3;

    iget-object v0, v0, Lcn/mhook/activity/debug/BreakpointActivity$3;->this$0:Lcn/mhook/activity/debug/BreakpointActivity;

    invoke-static {v0}, Lcn/mhook/activity/debug/BreakpointActivity;->-$$Nest$fgetpkg(Lcn/mhook/activity/debug/BreakpointActivity;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcn/mhook/activity/debug/BreakpointActivity$3$1;->this$1:Lcn/mhook/activity/debug/BreakpointActivity$3;

    iget-object v1, v1, Lcn/mhook/activity/debug/BreakpointActivity$3;->this$0:Lcn/mhook/activity/debug/BreakpointActivity;

    invoke-static {v1}, Lcn/mhook/activity/debug/BreakpointActivity;->-$$Nest$mlogger(Lcn/mhook/activity/debug/BreakpointActivity;)Lcn/mhook/debug/FridaServerManager$Progress;

    move-result-object v1

    invoke-static {v0, v1}, Lcn/mhook/debug/GadgetManager;->uninject(Ljava/lang/String;Lcn/mhook/debug/FridaServerManager$Progress;)Z

    return-void
.end method
