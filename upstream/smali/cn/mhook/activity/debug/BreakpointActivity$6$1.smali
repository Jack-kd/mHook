.class Lcn/mhook/activity/debug/BreakpointActivity$6$1;
.super Ljava/lang/Object;
.source "BreakpointActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/debug/BreakpointActivity$6;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/activity/debug/BreakpointActivity$6;


# direct methods
.method constructor <init>(Lcn/mhook/activity/debug/BreakpointActivity$6;)V
    .locals 0

    .line 165
    iput-object p1, p0, Lcn/mhook/activity/debug/BreakpointActivity$6$1;->this$1:Lcn/mhook/activity/debug/BreakpointActivity$6;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 168
    iget-object p1, p0, Lcn/mhook/activity/debug/BreakpointActivity$6$1;->this$1:Lcn/mhook/activity/debug/BreakpointActivity$6;

    iget-object p1, p1, Lcn/mhook/activity/debug/BreakpointActivity$6;->this$0:Lcn/mhook/activity/debug/BreakpointActivity;

    iget-object p2, p0, Lcn/mhook/activity/debug/BreakpointActivity$6$1;->this$1:Lcn/mhook/activity/debug/BreakpointActivity$6;

    iget-object p2, p2, Lcn/mhook/activity/debug/BreakpointActivity$6;->this$0:Lcn/mhook/activity/debug/BreakpointActivity;

    invoke-static {p2}, Lcn/mhook/activity/debug/BreakpointActivity;->-$$Nest$fgetpkg(Lcn/mhook/activity/debug/BreakpointActivity;)Ljava/lang/String;

    move-result-object p2

    iget-object v0, p0, Lcn/mhook/activity/debug/BreakpointActivity$6$1;->this$1:Lcn/mhook/activity/debug/BreakpointActivity$6;

    iget v0, v0, Lcn/mhook/activity/debug/BreakpointActivity$6;->val$index:I

    invoke-static {p1, p2, v0}, Lcn/mhook/debug/HookTaskStore;->remove(Landroid/content/Context;Ljava/lang/String;I)V

    .line 169
    iget-object p1, p0, Lcn/mhook/activity/debug/BreakpointActivity$6$1;->this$1:Lcn/mhook/activity/debug/BreakpointActivity$6;

    iget-object p1, p1, Lcn/mhook/activity/debug/BreakpointActivity$6;->this$0:Lcn/mhook/activity/debug/BreakpointActivity;

    invoke-static {p1}, Lcn/mhook/activity/debug/BreakpointActivity;->-$$Nest$mrefresh(Lcn/mhook/activity/debug/BreakpointActivity;)V

    return-void
.end method
