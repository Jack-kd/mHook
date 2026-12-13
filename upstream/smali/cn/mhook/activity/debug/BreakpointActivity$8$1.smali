.class Lcn/mhook/activity/debug/BreakpointActivity$8$1;
.super Ljava/lang/Object;
.source "BreakpointActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/debug/BreakpointActivity$8;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/activity/debug/BreakpointActivity$8;

.field final synthetic val$f:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcn/mhook/activity/debug/BreakpointActivity$8;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 232
    iput-object p1, p0, Lcn/mhook/activity/debug/BreakpointActivity$8$1;->this$1:Lcn/mhook/activity/debug/BreakpointActivity$8;

    iput-object p2, p0, Lcn/mhook/activity/debug/BreakpointActivity$8$1;->val$f:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 235
    iget-object v0, p0, Lcn/mhook/activity/debug/BreakpointActivity$8$1;->this$1:Lcn/mhook/activity/debug/BreakpointActivity$8;

    iget-object v0, v0, Lcn/mhook/activity/debug/BreakpointActivity$8;->this$0:Lcn/mhook/activity/debug/BreakpointActivity;

    invoke-static {v0}, Lcn/mhook/activity/debug/BreakpointActivity;->-$$Nest$fgettvOut(Lcn/mhook/activity/debug/BreakpointActivity;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcn/mhook/activity/debug/BreakpointActivity$8$1;->val$f:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
