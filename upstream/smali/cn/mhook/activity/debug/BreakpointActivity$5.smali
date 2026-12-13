.class Lcn/mhook/activity/debug/BreakpointActivity$5;
.super Ljava/lang/Object;
.source "BreakpointActivity.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/debug/BreakpointActivity;->makeRow(Lcn/mhook/debug/HookTaskStore$Item;I)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/debug/BreakpointActivity;

.field final synthetic val$index:I


# direct methods
.method constructor <init>(Lcn/mhook/activity/debug/BreakpointActivity;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 124
    iput-object p1, p0, Lcn/mhook/activity/debug/BreakpointActivity$5;->this$0:Lcn/mhook/activity/debug/BreakpointActivity;

    iput p2, p0, Lcn/mhook/activity/debug/BreakpointActivity$5;->val$index:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 2

    .line 127
    iget-object p1, p0, Lcn/mhook/activity/debug/BreakpointActivity$5;->this$0:Lcn/mhook/activity/debug/BreakpointActivity;

    invoke-static {p1}, Lcn/mhook/activity/debug/BreakpointActivity;->-$$Nest$fgetpkg(Lcn/mhook/activity/debug/BreakpointActivity;)Ljava/lang/String;

    move-result-object v0

    iget v1, p0, Lcn/mhook/activity/debug/BreakpointActivity$5;->val$index:I

    invoke-static {p1, v0, v1, p2}, Lcn/mhook/debug/HookTaskStore;->setEnabled(Landroid/content/Context;Ljava/lang/String;IZ)V

    return-void
.end method
